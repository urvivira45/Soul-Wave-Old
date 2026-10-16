# UI round: the plan

Written 16 October 2026. Nothing executed. Waiting for Urvi's OK.

I measured the live pages first rather than guessing, and two of the nine
items are not quite what they look like. Those are flagged below.

---

## 1. Header icons

**Measured, not guessed.** On desktop the centre lines already match:

```
nav link    centre 75
account     centre 75   box 18 x 18
cart link   centre 75   box 40 x 74
cart icon   centre 74   box 26 x 32
```

So nothing is on a different baseline. What makes it look wrong is that the
**two icons are different sizes**: the account glyph is 18px, the bag is 32px
tall, and the bag sits 1px low inside its own box. On mobile the bag is 1.8px
below the centre of the hamburger.

**Fix:** give both icons the same 24px box, centre the glyph inside it with
flex, and match the stroke weight. Desktop and mobile. The cart count badge
is positioned against the icon box, so it follows. Nothing about spacing or
the header layout changes.

## 2. Homepage Choose Your Kit cards

Price block becomes, in both cards:

```
₹1,449                                  small, grey, struck through
₹1,349   [ ₹675 a design ]              large, with the pill beside it
₹1,249 without needle                   small, grey
```

Single: ₹1,099 / ₹999 + "₹999 a design" / "₹899 without needle".

The "Plus 1 Adjustable Punch Needle..." line loses its manual breaks and
flows as one paragraph across the card.

Vertical spacing between badge, title, subtitle, price, included list and
button tightened so both cards are noticeably shorter. Cards become equal
height with the buttons on the same line, using flex rather than fixed
heights so it holds at any text length.

Edited in the Home page and in the "SW - Choose Your Kit" template, which are
two copies of the same section.

## 3. Kits page

Remove the reviews slider and the reels strip from this page. **Worth saying
plainly: those are the two blocks you asked me to add to this page earlier
today.** I will take them out; they stay on the homepage and product pages.

Grid becomes 4 per row on desktop, 3 on tablet, 2 on mobile, equal card
heights, Combo first then the designs. All four products sit in one row on
desktop.

## 4. All product pages

**Gallery order.** The single pages are already main photo then kitcontents.
The Combo is currently combo-1, design1, design2, design3, kitcontents, so
kitcontents moves to second. The rest of the Combo gallery is governed by
item 6 below.

**Trust line.** It is a two-item list with no alignment rules at all, which
is why it looks crooked. It becomes a centred flex row under the buttons,
icons optically centred against the text, even spacing. On mobile it stacks
into two centred lines with no dot.

**You May Also Like**, new section under the buttons and the Combo nudge,
above the accordions. Three cards, same style as the grid: image, name,
with-needle price, struck price, Get My Kit.

- On a single design page: the Combo first, then two other designs.
- On the Combo page: three single designs.

Auto-picked from the Single Kits category, so new designs join the rotation
with nothing to edit. Horizontal scroll on mobile.

## 5. Single design pages

The "Choose your design" circles come out entirely. You May Also Like now
carries the other designs. The Combo nudge line and its button stay exactly
as they are.

## 6. Combo page

**Circles**: 5 per row on desktop, 4 on mobile, so ten designs stay tidy.

**Gallery reacts to the picks**, using each design product's own photo, so a
new design works with no extra work:

| State | Main image | Thumbnails |
|---|---|---|
| nothing picked | the combo photo | as now |
| 1 picked | that design's photo | that design first |
| 2 picked | the second design's photo | the two picked, then kitcontents |
| one deselected | back a step | follows |

**Buttons.** The disabled state currently renders pale green, which reads as
broken rather than waiting. It becomes the normal brand button at 50% opacity
with helper text underneath, "Pick 2 designs to continue". Once two are
picked the buttons are byte for byte the same style as the single page: I
will compare the computed colours on both pages and show you the numbers
rather than claiming they match.

"Most ordered" badge untouched.

## 7. Not touched

Checkout, Razorpay, shipping, stock logic, prices, the "only 49 left" lines,
fonts, colours, header layout, footer, announcement bar. No page rebuilt.

---

## Before I start

- Full database and file backup, as before.

## Afterwards

Desktop and mobile screenshots of: the homepage cards, the kits page, one
single design page, and the Combo page in three states, nothing picked, one
picked, two picked.

---

## Two things to confirm

1. **The kits page reviews and reels** are the blocks added earlier today.
   Removing them is item 3, so I am taking them out unless you say otherwise.

2. **With three designs, You May Also Like on a single page** shows the Combo
   plus the only two other designs, so there is nothing to rotate yet. It
   will rotate once there are four or more. Nothing to decide, just so the
   first look is not a surprise.
