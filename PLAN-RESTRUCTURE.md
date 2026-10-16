# Catalogue restructure: the plan

Written 16 October 2026. Nothing has been executed. This waits for Urvi's OK.

Two small things were done already because they were separate and clearly
wrong: the Instagram handle, and a check of how the Combo is built.

---

## What I found before planning

### 1. The Combo does not scale, and it is worse than you thought

"Choose 2 designs" is **not** a real attribute. It is a plain text attribute
that exists on that one product, holding one option per **pair**, and there is
one variation per pair per needle choice.

| Designs | Pairs | Variations to create by hand |
|---|---|---|
| 3, today | 3 | 6 |
| 4 | 6 | 12 |
| 6 | 15 | 30 |
| 10 | 45 | **90** |

So adding one design is not one step. With 6 designs live, adding a 7th means
creating 6 new pair options and 12 new variations, by hand, correctly, every
time. That is the thing that will break.

### 2. Nothing is protected by order history

```
order line items in the whole store: 0
```

The store was emptied on 14 October. **Super Combo and the old Single product
can both be deleted outright.** Nothing to draft, no order records at risk.

### 3. Stock is already per design, and survives the split

```
sw_design_stock: butterfly-bloom 19, you-got-this 20, mountain-escape 40
```

Stock is counted in design panels, held outside the products, and no product
manages its own stock. Splitting the Single into three products does not touch
it. This is why the split is safe.

### 4. The old /product/ URLs already redirect

```
/product/single-punch-needle-kit/  301 -> /punch-needle-kits/single-punch-needle-kit/
```

So a redirect on the `/punch-needle-kits/` address covers both. Four redirects
total, not eight.

### 5. Rank Math Redirections is switched off

It is a module of the plugin you already have, not a new plugin. It needs
switching on. **No new plugins are needed for any of this.**

---

## On sitemap instead of a URL map

A sitemap says "here is what exists today". It cannot say "this page became
that one". They do different jobs and the restructure needs both.

Without redirects, three things happen that a sitemap cannot prevent:

1. Anyone holding the old link, from an ad, a WhatsApp share, or a Google
   result that has not refreshed yet, lands on a 404.
2. The ranking that `/single-punch-needle-kit/` has built is lost rather than
   passed to the pages that replace it.
3. Google keeps the dead URL in its index for weeks, so the 404 is what new
   visitors see.

You are right that it is small. **Your brief already contains the whole map.**
It is four lines:

| Old | New |
|---|---|
| `/punch-needle-kits/super-combo-punch-needle-kit/` | `/punch-needle-kits/combo-punch-needle-kit/` |
| `/product/super-combo-punch-needle-kit/` | same, already chains |
| `/punch-needle-kits/single-punch-needle-kit/` | `/punch-needle-kits/` |
| `/product/single-punch-needle-kit/` | same, already chains |

Then resubmit the sitemap, which is your instinct and is also correct. Both,
not one or the other. Ten minutes of work.

---

## The plan

### Step 0, before anything

- Full database dump and a file copy of the theme and uploads, named
  `pre-restructure-<date>.sql`, kept where the other backups are.
- The "before" scan you asked for: every row in posts, postmeta, Elementor
  data, Rank Math meta, menus and widgets containing Super Combo,
  super-combo, 3 designs, 1,699, 1699, 1,599, 1599. Given to you as a list
  before anything is cleaned, and again afterwards.

### Step 1, delete Super Combo

Delete the product permanently. Add the two redirects. Remove the image from
the media library's usage. Then the copy, in every place you listed: homepage
Choose Your Kit (2 cards, centred), the kits grid, Rank Math meta and OG and
Twitter descriptions, the three-tier savings block, and the FAQ question
rewritten to "Does the Combo Kit come with two Punch Needles?" with its schema
re-checked.

### Step 2, split the Single into three products

Three new variable products, needle attribute only, 999 with and 899 without,
regular 1,099, Save 100 badge, same stock behaviour.

Each page is a copy of the current Single page's layout and sections, with:

- That design's photo first, then kitcontents.jpg, other designs' photos gone.
- The design circles kept but turned into **links to the sibling products**,
  current one highlighted, Design dropdown removed from the add to cart form.
  Generated from the Single Kits category, so a new design appears on every
  page by itself.
- Description accordion rewritten to that design only, using the existing
  one-line description for it. I will show you the three lines I extract
  before they go live, because this is the one place I would otherwise be
  writing copy.
- Rank Math title, focus keyword and meta description per page.
- The savings block reduced to the Combo line and its button.

Old Single URL redirected to `/punch-needle-kits/`. Old product deleted, which
is safe: no orders reference it.

Category "Punch Needle" with child "Single Kits". The three designs go in
Single Kits, the Combo in Punch Needle.

### Step 3, the Combo

This is the part that needs your decision. **See the questions below.**

Also fixed regardless: the homepage Combo image points at
`/product/combo-punch-needle-kit/` while the button points at
`/punch-needle-kits/combo-punch-needle-kit/`. Both will use the second.

### Step 4, the kits page

Hero untouched. Results count and sorting dropdown removed. Grid: Combo first,
then every Single design from the category, newest last. Current card style
kept. Design name as the card title, that design's image only. Two per row on
mobile, three on desktop. The reviews slider after the first row, the reels
strip after the grid. Built as one reusable section so a future product line
can sit above it. No filter chips.

### Step 5, the homepage

Two cards, Combo left with its highlighted border, Single right. Combo button
to the Combo page. Single button **and** the card image to
`/punch-needle-kits/`. "Any 1 design" stays. Nothing else on the homepage
touched.

### Step 6, the FAQ

"Are more designs coming" becomes the generic line linking to the kits page.
"What's inside" gains the Combo line about 2 hoops, 2 fabrics and 1 shared
Punch Needle. Schema re-checked after both.

### Afterwards

The mobile walk-through you listed, the Combo test, all four redirects, then
schema and sitemap redone and resubmitted to Search Console. Then the five
step checklist for adding a new design.

---

## What I will not touch

Checkout, Razorpay, shipping, stock counting, the "only 49 left" line, fonts,
colours, header, footer, announcement bar. No page rebuilt from scratch.

---

## Questions that change the work

**1. How should the Combo store its two designs?**

My recommendation: stop using variations for the designs. Price depends only
on the needle, never on which two designs, so the designs do not need to be
variations at all.

- The Combo keeps **two variations only**, with needle and without.
- The two chosen designs are captured from the circle UI and written onto the
  order line, where they show on the order, in the emails and on the packing
  view.
- Adding a design becomes one step: publish the single product. It appears in
  the grid, in the single pages' circles and in the Combo's circles by itself.

This keeps your circle UI exactly as it looks now. The cost is that the two
designs live as order line information rather than as a variation, so I will
test specifically that Magic Checkout carries them through to the order.

The alternative, two Design dropdowns, still multiplies: 3 by 3 by 2 is 18
variations today and grows as the square. I do not recommend it.

**2. Can a Combo be two of the same design?** Today it cannot: only the three
distinct pairs exist. Someone buying two of one design for a friend has no way
to do it. Should the new circle UI allow picking the same design twice?

**3. The reels are still placeholders, on the live site.** Every "Real People,
Real Kits" link on the homepage and the product pages points at
`instagram.com/reel/PASTE-REEL-1-LINK/`. Six on the homepage, five on each
product page. Clicking one goes nowhere. This is on the page ads will land on.
I need the six real reel URLs. This is separate from the restructure but
should not go live with it.
