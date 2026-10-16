# Soul Wave: where everything stands

16 October 2026, end of the catalogue restructure and the UI round.

---

## The catalogue

| | |
|---|---|
| Combo Punch Needle Kit | 2 variations: with needle ₹1,349, without ₹1,249 |
| Single, Butterfly Bloom | with needle ₹999, without ₹899 |
| Single, You Got This | same |
| Single, Mountain Escape | same |
| Super Combo | deleted, with redirects |

The Combo's two designs are chosen on the page and kept on the order line,
so the Combo stays at two variations however many designs exist. Ten designs
would have meant 45 pairs and 90 variations under the old setup.

**Adding a design is five steps**, written up in ADDING-A-DESIGN.md. Nothing
else needs editing: the grid, the circles and the Combo picker all read the
published products.

### Redirects, all verified from outside

```
/punch-needle-kits/super-combo-punch-needle-kit/  ->  /punch-needle-kits/combo-punch-needle-kit/
/product/super-combo-punch-needle-kit/            ->  /punch-needle-kits/combo-punch-needle-kit/
/punch-needle-kits/single-punch-needle-kit/       ->  /punch-needle-kits/
/product/single-punch-needle-kit/                 ->  /punch-needle-kits/
```

### Stock

Counted in design panels, outside the products: butterfly-bloom, you-got-this,
mountain-escape. A single kit takes one panel, a Combo takes the two chosen.
Taking and returning was tested through a real order.

---

## Copy

- **E1 to E8 and W1 to W9**: installed, Urvi's words, kept verbatim in
  COPY-AS-SENT.md. Support hours Monday to Saturday 11 AM to 7 PM, abandoned
  cart at 1, 24 and 72 hours, E4 its own email, W3 and W4 separate.
- **Design descriptions**: all four installed verbatim, 16 Oct. Her headings
  are deliberately not on the page.
- **The Combo saving** reads "up to ₹649", worked out from live prices.
- The accordion is called **Design Description**.

---

## The pages

**Homepage**: two kit cards, Combo and Single, equal height, buttons in line.
Price block as originally designed: struck price, then With needle and Without
needle labelled side by side. No per-design line.

**Kits page**: 4 per row on desktop, 3 on tablet, 2 on a phone, equal heights,
Combo first then the designs oldest first. No results count, no sorting
dropdown, no reviews or reels on this page.

**Single design pages**: no design circles. Combo nudge, then You May Also
Like.

**Combo page**: circles 5 per row on desktop, 4 on a phone; the main photo and
thumbnails follow the picks; two of the same design refused.

**You May Also Like**: first thing below the product, full width, homepage
yellow with a wave top and bottom. Three cards, auto-picked.

**Header**: nav, logo, person and bag all centre at 75.

---

## Open, mine

1. Shadowfax 360 sequence: box weights, the manual run, tracking into Dispatched
2. Plugin updates, and the written update procedure
3. Read every email word by word, on a phone
4. SEO and schema re-check now the catalogue is settled
5. Handover, including refunds in WooCommerce **and** in Razorpay
6. The six Instagram reel links, when Urvi sends them, to replace the
   PASTE-REEL placeholders that are still live on the homepage and product pages
7. One real test order, last

## Open, Urvi's

- Rotate the Razorpay key pair
- Rank Math meta description on each of the three design products
- Delete the UptimeRobot monitor on /login, which is a redirect and will cry wolf

---

## Backups taken today

```
pre-restructure-20261016-1514.sql        16M
pre-restructure-files-20261016-1514.tar.gz  36M
pre-ui-20261016-1730.sql                 16M
```
