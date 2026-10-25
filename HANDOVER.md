# Running Soul Wave

Written 17 October 2026, updated 24 October. This describes the site as it is, not as it was
planned. Everything here has been checked against the live site.

If you read one section, read **Refunds**. It is the only job where doing
half of it leaves money in the wrong place.

---

## 1. Refunds: both halves, always

The money left through Razorpay, so it has to go back through Razorpay.
**WooCommerce alone only changes a status.** Doing one half and not the other
is the mistake to avoid: the customer sees "Refunded" on their order and no
money arrives.

### Half one, in WooCommerce

1. **WooCommerce → Orders**, open the order.
2. Scroll to the item lines and click **Refund**.
3. Type the quantity or the amount. For a whole order, use **Refund amount**
   and enter the full total.
4. Add a reason. It is for you, not the customer.
5. Click **Refund manually**.

**Refund manually** is the right button. The other one tries to tell Razorpay
to do it, and that only works if the API keys have refund permission. Manual
keeps the two halves separate and visible, which is what you want while you
are learning this.

### Half two, in Razorpay

1. Sign in at **dashboard.razorpay.com**.
2. **Transactions → Payments**, find the payment. Search by the customer's
   email or the amount.
3. Open it and click **Refund**.
4. Choose **Full** or **Partial**, and enter the amount if partial.
5. Confirm.

Razorpay refunds take **5 to 7 working days** to reach the customer's bank.
Tell them that, because they will ask.

### Then

- The customer gets the refund email automatically, E6.
- The design panels go back into stock on their own.
- If the order had store credit attached and it is unused, delete that coupon
  in **Marketing → Coupons** so it cannot be spent on a refunded order.
- If the order used **Buy 2 Get 1 Free**, its notes say which kit was the
  free one. The discount is spread across all the kits in the order, so for
  a partial return refund what the customer actually paid for the kits that
  come back (the item lines show it), never the full shop price.

---

## 2. Adding a new design

Five steps, written out in **ADDING-A-DESIGN.md**. The short version:

1. Upload the photo, with alt text.
2. **Products → Attributes → Design → Configure terms**, add the name.
3. Duplicate an existing design product, change title, permalink,
   description, image, SKU and the Design attribute.
4. **WooCommerce → Design stock**, set how many panels you have.
5. Check it appears on the kits page, in the other designs' You May Also
   Like, and in the Combo picker.

Nothing else needs touching. The grid, the circles and the Combo picker all
read the published products.

---

## 3. Stock, which is counted in panels

Stock is **not** counted in kits. It is counted in printed design panels, in
**WooCommerce → Design stock**.

- A single kit uses **one** panel of its design.
- A Combo uses **one panel of each** of the two designs chosen.

A kit goes unavailable by itself when any design it needs reaches zero, and
the Combo stops offering that design. Today:

```
butterfly-bloom  19
you-got-this     20
mountain-escape  40
```

Separately, **"Only 49 left"** on the kits page is the launch pool, a single
number in Settings, not the panel counts. Change it there when you want.

---

## 4. Orders, day to day

The statuses, in the order an order moves through them:

| Status | What it means | What it sends |
|---|---|---|
| Pending | started, not paid | nothing |
| **Processing** | paid | E1 order confirmation |
| **Dispatched** | you posted it | E2, with tracking |
| **Completed** | delivered | E3, with the coupon |
| Refunded | you refunded | E6 |

**Dispatched is a Soul Wave status, not a WooCommerce one.** It exists so the
tracking email is separate from the delivered email.

To dispatch: open the order, fill in **Courier**, **Tracking number** and
**Tracking link** in the Soul Wave box, then set the status to Dispatched.
The email will not send without the tracking link.

**Completed means delivered.** Do not mark an order Completed when you post
it, or the customer gets the "your kit should have reached you" email while
it is still in a van.

---

## 5. WhatsApp, by hand

Every order screen has a **Send on WhatsApp** box with the messages
pre-written and that customer's name, order number and tracking already in
them. Press the button, read it, send it.

**WooCommerce → Check-ins** is the Saturday list: everyone due a weekly
check-in, with the right message for their week. Check-ins go out Saturdays
at 4pm. A kit delivered by Wednesday gets its first one that Saturday;
Thursday onwards waits for the next.

If a customer says the kit is a gift, fill in the **This kit is a gift** box
on their order with the recipient's name and number. The four weekly
check-ins and the review ask then go to the recipient; order updates stay
with the buyer.

---

## 6. The emails, and where each one is written

| | When | Where to edit |
|---|---|---|
| E1 order confirmation | paid | `woocommerce/emails/customer-processing-order.php` |
| E2 dispatched | you set Dispatched | `woocommerce/emails/sw-dispatched.php` |
| E3 delivered, with coupon | you set Completed | `woocommerce/emails/customer-completed-order.php` |
| E4 review request | 48h after Completed | `inc/followup-emails.php` |
| E5 coupon reminder | day 75 of 90 | `inc/store-credit.php` |
| E6 refund | you refund | `woocommerce/emails/customer-refunded-order.php` |
| E7 sign-in code | they ask for one | `inc/otp-login.php` |
| E8 club welcome | they join the popup | `inc/followup-emails.php` |

Subjects are in `inc/email-subjects.php`. Anything you type into
**WooCommerce → Settings → Emails** wins over those, so that screen is the
safe place to change a subject without touching code.

The abandoned cart emails are different: they live in the plugin, under
**WooCommerce → Cart Abandonment**, and go at 1 hour, 24 hours and 72 hours.

---

## 7. Store credit

- Earned on the **first order only**, per email address.
- **₹100** for a single kit, **₹150** for a Combo.
- Created when the order is set to **Completed**, never before.
- Valid **90 days**, single use, locked to that email, cannot be stacked.
- The customer sees it in **Orders** on their account, in E3, and again in E5
  on day 75.

They never need to type the code: the button applies it for them.

---

## 7b. Buy 2 Get 1 Free

- **Automatic. No code.** For every 3 kits in the cart, the cheapest one is
  free. A Combo counts as one kit, and quantity counts (one design × 3 is 3
  kits). 3 to 5 kits: 1 free. 6 to 8: 2 free. And so on.
- Only products in **Punch Needle Kits** count.
- It does not stack with store credit. If both would apply, the offer wins
  and the customer is told their credit is saved for next time.
- **To switch it on or off, or set a last day:** Settings → General, section
  *Buy 2 Get 1 Free*. Off hides the product page card, the banner line, the
  cart message and the discount, everywhere at once. The cache clears itself
  when you save. With a last day set, it stops at midnight India time after
  that day.

**How it works, in case Razorpay ever changes.** Magic Checkout throws away
every discount except coupons, so the offer is a coupon the site applies by
itself. The customer never types it and nobody can use it up. In the payment
popup it shows as "₹999 saved with buy2get1free". If Razorpay ever starts
showing a full-price total in the popup, that is the first thing to check.

There is one coupon called **buy2get1free** in Marketing → Coupons. It is
there only so the offer shows in the popup's coupon list with the line
"Add any 3 kits. The lowest-priced one is on us." **Do not edit or delete
it**; its amount says ₹0 on purpose, the real discount is worked out by the
site. The switch publishes and unpublishes it for you.

## 7c. The cart is the side drawer

- Add to cart, the bag icon and the phone bar's bag all open the side cart.
  Nobody is sent to the cart page any more (it still works if typed in).
- **Buy now** adds the kit to whatever is already in the cart and opens
  Magic Checkout for the whole cart. Razorpay's own Buy now emptied the cart
  first; `inc/side-cart.php` explains why ours replaces it. If Razorpay is
  ever updated and Buy now starts losing items again, check that file first.
- The side cart suggests the other designs, each with a one-tap
  "+ With needle" / "+ Without needle". Each kit in it has − and + buttons.
- Buy now leaves the side cart open behind the payment popup, so closing the
  popup lands the customer on their cart.
- While the offer runs the moving banner carries one message,
  "Buy 2 Get 1 Free | Free Shipping Across India". Switch the offer off and
  the banner goes back to its usual lines (edited in Appearance → Customize,
  header HTML 1).

---

## 8. Settings worth knowing

**Settings → General**, near the bottom:

| | |
|---|---|
| Google review link | where E4 sends people |
| Google Sheet web app | where every message is logged |
| GA4, Meta Pixel, Clarity ids | empty means that script never loads |
| Buy 2 Get 1 Free | the on/off switch and the optional last day |

Tracking only runs after a visitor accepts cookies. Empty any id and that
one stops entirely.

---

## 9. Updating WordPress and plugins

**Before you touch anything:** back up. From the server,

```
wp db export ~/before-update-$(date +%Y%m%d).sql
```

or use your host's backup button. Backups already on the server:

```
soulwave-LIVE-2026-10-12.sql          the first live copy
pre-restructure-20261016-1514.sql     before the catalogue change
pre-updates-20261016-2204.sql         before the last plugin updates
```

Then update **one plugin at a time**, and after each one open the homepage,
a kit page, the cart and the account page. If something breaks you know
exactly which plugin did it.

**Never auto-update these three:** WooCommerce, Elementor and Razorpay. They
are the ones that break layouts and checkouts. Update them when you have
twenty minutes to look afterwards, never on a Friday night.

---

## 10. The thing that will bite someone eventually

**Page caching is on.** Pages are served as photographs taken up to a day
ago. If you change something and do not see it:

1. **LiteSpeed Cache → Toolbox → Purge All**, or
2. Add `?x=1` to the address to see the real page.

Stock, orders and product edits purge the cache by themselves. Elementor
edits usually do. Anything else, purge it yourself.

Cart, checkout and account pages are never cached, and a logged-in person
never sees a cached page.

---

## 10b. Two cache rules that look harmless and are not

- **Keep LiteSpeed's public cache time at 10 hours (36000 seconds), never 24.**
  Cached pages carry the security token Razorpay's checkout and the join
  popup need. Those tokens stop working 12 to 24 hours after they are made.
  At 24 hours a page could be served with a dead token and checkout would
  fail with "Authentication failed". At 10 hours that cannot happen.
- **Nothing that depends on the visitor may be decided on the server.** The
  same cached page goes to everyone. That is why the consent banner, the
  tracking and the Meta and Google events all run in the browser. ViewContent,
  AddToCart and InitiateCheckout were silently missing from 16 to 24 October
  because they were decided on the server.

## 10c. Things checked before ads (25 October)

- Abandoned-cart reminders stop for every cart of a buyer once they pay
  (`inc/side-cart.php`). The plugin alone stopped only one.
- `/checkout/` is never shown: it opens the side cart and Magic Checkout.
- Photos are kept at full quality, by choice: zoomed-in detail matters more
  than the extra load time. (A test re-save at lower quality was undone the
  same day; that backup is `images-pre-compress-20261025.tar.gz`.)
- On phones, while the cart has something in it, the bottom bar shows the
  bag, the total and View cart.
- Purchase fires once per order, with the amount actually paid, on the
  thank-you page. It needs the visitor to have accepted cookies, like every
  other tracking event.

## 11. Where the custom code lives

All of it is in the child theme, `wp-content/themes/soulwave-child`, about
8,000 lines across 34 files in `inc/`. Each file starts with a comment saying
what it does and, where it matters, why. The ones you are most likely to need:

| File | What it holds |
|---|---|
| `product-page.php` | the whole kit page: accordions, circles, FAQs, schema |
| `design-picker.php` | the Combo's two-design picker, You May Also Like |
| `store-credit.php` | the coupon, start to finish |
| `offer-b2g1.php` | Buy 2 Get 1 Free: the maths, the cards, the switch |
| `side-cart.php` | the side cart, its suggestions, and Buy now |
| `followup-emails.php` | E4 and E8, and the latest-kits block |
| `orders.php` | the Dispatched status and its email |
| `checkins.php` | the Saturday list |
| `whatsapp-manual.php` | every WhatsApp message |
| `llms-txt.php` | what AI engines read |
| `faq-data.php` | the FAQ copy, used by the page, the schema and llms.txt |

**Two rules that are not obvious:**

- `inc/faq-data.php` is the only place FAQ copy should be edited. The FAQ
  page, the schema and llms.txt all read it. Editing the page alone makes
  them disagree.
- Never run `build-home.php` in the build scripts. It rebuilds the homepage
  from September files and would erase every edit since.

---

## 12. If something goes properly wrong

1. **Is it just the cache?** Add `?x=1` to the address. If the page is fine
   that way, purge the cache.
2. **Did a plugin update just happen?** Deactivate the last one you updated.
3. **Is the site down or only slow?** UptimeRobot will have emailed you.
4. **White screen?** Rename the child theme folder over SFTP to
   `soulwave-child-off`. The site falls back to Astra: ugly, but working and
   taking orders. Then call for help.

Restore from a backup only as a last resort, and know that **orders placed
since that backup will be lost**. Write down any order numbers first.
