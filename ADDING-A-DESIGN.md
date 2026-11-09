# Adding a new design

Five steps. Nothing else has to be touched: the kits grid, the circles on
every design page and the Combo picker all read the published products, so a
new design appears in all three by itself.

---

## 1. Upload the photo

Media > Add New. One photo of the finished hoop, the same framing as the
existing three. Fill in the **Alt text**, for example
"Rose Garden finished Punch Needle design in a wooden hoop".

## 2. Add the design to the Design attribute

Products > Attributes > Design > **Configure terms** > add the name, for
example **Rose Garden**. Let WordPress make the slug.

## 3. Copy an existing design product

Products > find **Single Punch Needle Kit - Butterfly Bloom** > hover >
**Duplicate**. Then on the copy:

- **Title**: `Single Punch Needle Kit - Rose Garden`
- **Permalink**: `single-punch-needle-kit-rose-garden`
- **Description**: your words for this design
- **Product image**: the new photo. **Gallery**: leave the kit contents photo
- **SKU** (Inventory tab): something like `SW-SGL-RG`
- **Attributes** tab: change **Design** from Butterfly Bloom to **Rose Garden**.
  Leave Needle exactly as it is, and leave "Used for variations" unticked on
  Design and ticked on Needle
- **Categories**: Punch Needle Kits and Single Kits, both ticked
- **Variations** tab: check the two are still 999 with needle and 899 without,
  regular 1,099

Publish.

## 4. Set the panel count

WooCommerce > Design stock > the new design appears > type how many printed
panels you have. The kit goes unavailable on its own when it reaches zero,
and the Combo stops offering that design.

## 5. Check it landed

Open `/punch-needle-kits/`. The new kit is last in the grid. Open any other
design page: its circle is there. Open the Combo: it is in the picker.

If it is missing from all three, step 2 or the Attributes tab in step 3 is
what to look at: the product needs the Design attribute set to exactly one
design.

---

## What you never have to do again

- No new Combo variations. The Combo has two, with needle and without, and
  that does not change however many designs exist.
- No editing the circles. They are generated.
- No editing the grid. It orders itself.
- No menu order to set. A new design goes to the end automatically.
- No Combo photos to add. The Combo's gallery adds the new design's photo
  by itself once the design is published.

## Rank Math, worth two minutes

On the new product, scroll to the Rank Math box:

- **Focus keyword**: something like `rose garden punch needle kit`
- **Title**: `Single Punch Needle Kit - Rose Garden | Soul Wave`
- **Description**: one sentence, your words

Then Rank Math > Sitemap, or just wait: the sitemap rebuilds by itself and
Search Console picks it up.
