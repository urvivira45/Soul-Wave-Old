import re, sys, html as H
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import mm
from reportlab.lib import colors
from reportlab.platypus import (SimpleDocTemplate, Paragraph, Spacer, Table,
                                TableStyle, Preformatted, HRFlowable, KeepTogether)

TEAL = colors.HexColor('#217E73')
INK  = colors.HexColor('#2B2B2B')
GREY = colors.HexColor('#6B6B6B')
MINT = colors.HexColor('#EEF9F9')
LINE = colors.HexColor('#E3EFEE')

S = getSampleStyleSheet()
st = {
    'title': ParagraphStyle('t', parent=S['Title'], fontName='Helvetica-Bold', fontSize=23,
                            leading=27, textColor=TEAL, alignment=0, spaceAfter=2),
    'sub':   ParagraphStyle('sub', parent=S['Normal'], fontSize=9.5, textColor=GREY, spaceAfter=14),
    'h1':    ParagraphStyle('h1', parent=S['Heading1'], fontName='Helvetica-Bold', fontSize=14.5,
                            leading=18, textColor=TEAL, spaceBefore=17, spaceAfter=6),
    'h2':    ParagraphStyle('h2', parent=S['Heading2'], fontName='Helvetica-Bold', fontSize=11.5,
                            leading=15, textColor=INK, spaceBefore=11, spaceAfter=4),
    'body':  ParagraphStyle('b', parent=S['Normal'], fontName='Helvetica', fontSize=10,
                            leading=14.5, textColor=INK, spaceAfter=6),
    'li':    ParagraphStyle('li', parent=S['Normal'], fontName='Helvetica', fontSize=10,
                            leading=14.5, textColor=INK, leftIndent=14, bulletIndent=3, spaceAfter=2),
    'code':  ParagraphStyle('c', fontName='Courier', fontSize=8.3, leading=11, textColor=INK,
                            backColor=MINT, borderPadding=7, spaceBefore=4, spaceAfter=8),
    'cell':  ParagraphStyle('cell', fontName='Helvetica', fontSize=9, leading=12.5, textColor=INK),
    'cellh': ParagraphStyle('cellh', fontName='Helvetica-Bold', fontSize=9, leading=12.5, textColor=colors.white),
}

def inline(t):
    t = H.escape(t)
    t = re.sub(r'`([^`]+)`', r'<font face="Courier" size="9" color="#217E73">\1</font>', t)
    t = re.sub(r'\*\*([^*]+)\*\*', r'<b>\1</b>', t)
    t = re.sub(r'(?<!\*)\*([^*]+)\*(?!\*)', r'<i>\1</i>', t)
    t = re.sub(r'\[([^\]]+)\]\(([^)]+)\)', r'<font color="#217E73">\1</font>', t)
    return t

def build(md_path, pdf_path, subtitle):
    lines = open(md_path, encoding='utf-8').read().split('\n')
    flow, i = [], 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('```'):
            i += 1; buf = []
            while i < len(lines) and not lines[i].startswith('```'):
                buf.append(lines[i]); i += 1
            i += 1
            flow.append(Preformatted('\n'.join(buf), st['code'])); continue
        if ln.startswith('|') and i + 1 < len(lines) and set(lines[i+1].replace('|','').strip()) <= set('-: '):
            head = [c.strip() for c in ln.strip('|').split('|')]
            i += 2; rows = []
            while i < len(lines) and lines[i].startswith('|'):
                rows.append([c.strip() for c in lines[i].strip('|').split('|')]); i += 1
            data = [[Paragraph(inline(c), st['cellh']) for c in head]] + \
                   [[Paragraph(inline(c), st['cell']) for c in r] for r in rows]
            n = len(head)
            tbl = Table(data, colWidths=[(170*mm)/n]*n, hAlign='LEFT')
            tbl.setStyle(TableStyle([
                ('BACKGROUND',(0,0),(-1,0), TEAL),
                ('ROWBACKGROUNDS',(0,1),(-1,-1), [colors.white, MINT]),
                ('GRID',(0,0),(-1,-1), 0.4, LINE),
                ('VALIGN',(0,0),(-1,-1),'TOP'),
                ('LEFTPADDING',(0,0),(-1,-1),6), ('RIGHTPADDING',(0,0),(-1,-1),6),
                ('TOPPADDING',(0,0),(-1,-1),5), ('BOTTOMPADDING',(0,0),(-1,-1),5),
            ]))
            flow += [Spacer(1,4), tbl, Spacer(1,10)]; continue
        if ln.strip() == '---':
            flow.append(HRFlowable(width='100%', color=LINE, spaceBefore=10, spaceAfter=10)); i += 1; continue
        if ln.startswith('### '):
            flow.append(Paragraph(inline(ln[4:]), st['h2'])); i += 1; continue
        if ln.startswith('## '):
            flow.append(Paragraph(inline(ln[3:]), st['h1'])); i += 1; continue
        if ln.startswith('# '):
            flow.append(Paragraph(inline(ln[2:]), st['title']))
            flow.append(Paragraph(subtitle, st['sub'])); i += 1; continue
        m = re.match(r'^(\s*)[-*] (.+)', ln)
        if m:
            flow.append(Paragraph(inline(m.group(2)), st['li'], bulletText='•')); i += 1; continue
        m = re.match(r'^(\s*)(\d+)\. (.+)', ln)
        if m:
            flow.append(Paragraph(inline(m.group(3)), st['li'], bulletText=m.group(2)+'.')); i += 1; continue
        if ln.startswith('> '):
            flow.append(Paragraph(inline(ln[2:]), ParagraphStyle('q', parent=st['body'],
                        leftIndent=12, textColor=GREY, fontName='Helvetica-Oblique'))); i += 1; continue
        if ln.strip():
            para = [ln]
            while i+1 < len(lines) and lines[i+1].strip() and not re.match(r'^(#|\||```|>|\s*[-*0-9])', lines[i+1]):
                i += 1; para.append(lines[i])
            flow.append(Paragraph(inline(' '.join(para)), st['body']))
        i += 1

    def footer(c, d):
        c.saveState()
        c.setFont('Helvetica', 8); c.setFillColor(GREY)
        c.drawString(20*mm, 12*mm, 'Soul Wave')
        c.drawRightString(190*mm, 12*mm, 'Page %d' % d.page)
        c.setStrokeColor(LINE); c.line(20*mm, 16*mm, 190*mm, 16*mm)
        c.restoreState()

    SimpleDocTemplate(pdf_path, pagesize=A4, leftMargin=20*mm, rightMargin=20*mm,
                      topMargin=18*mm, bottomMargin=22*mm,
                      title=subtitle).build(flow, onFirstPage=footer, onLaterPages=footer)
    print('wrote', pdf_path)

build(sys.argv[1], sys.argv[2], sys.argv[3])
