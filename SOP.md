# Soul Wave: how the website works

**Read this first.** It describes soulwave.co.in as it actually runs,
written 5 November 2026 and checked line by line against the live site on
9 November 2026. Everything in it was read from the live site, not from
memory or from old chat logs.

It is written for two readers: Urvi, who runs the shop, and any AI assistant
asked to help with it. If you are an AI reading this, treat it as the current
state of the system and do not assume anything here matches a generic
WooCommerce install. Most of it is custom.

---

## 1. What this is

A WordPress + WooCommerce shop selling beginner DIY Punch Needle kits from
Mumbai, India. Prepaid only, free shipping across India, no international
shipping.

| | |
|---|---|
| Live site | soulwave.co.in |
| Host | MilesWeb, LiteSpeed, IP 45.199.139.29 |
| Admin | soulwave.co.in/wp-admin, one administrator, `urvi` |
| Payments | Razorpay Magic Checkout, LIVE keys |
| Theme | Astra + a child theme, `soulwave-child`, ~7,850 lines of custom PHP |
| Email sending | WP Mail SMTP through Brevo, from orders@soulwave.co.in |

**Important for anyone making changes:** roughly 36 custom PHP files do the
real work. The site is not "a WooCommerce shop with a theme". Changing
WooCommerce behaviour usually means editing one of those files, not a
setting.

---

## 2. The catalogue

Eight products. Each is a *variable* product whose only variation is the
needle.

| Product | Slug | With needle | Without needle |
|---|---|---|---|
| Combo Punch Needle Kit | `combo-punch-needle-kit` | ₹1,349 | ₹1,249 |
| Single, Butterfly Bloom | `single-punch-needle-kit-butterfly-bloom` | ₹999 | ₹899 |
| Single, You Got This | `single-punch-needle-kit-you-got-this` | ₹999 | ₹899 |
| Single, Mountain Escape | `single-punch-needle-kit-mountain-escape` | ₹999 | ₹899 |
| Single, Dino-mite | `single-punch-needle-kit-dino-mite` | ₹999 | ₹899 |
| Single, Lovebug | `single-punch-needle-kit-lovebug` | ₹999 | ₹899 |
| Single, Purrfectly | `single-punch-needle-kit-purrfectly` | ₹999 | ₹899 |
| Single, Cosmic Dreams | `single-punch-needle-kit-cosmic-dreams` | ₹999 | ₹899 |

The last four were added and published on 9 November 2026, with 50 panels
each.

**The Combo's photos.** People land on its own photo (Butterfly Bloom and
Mountain Escape together). The thumbnail strip reads: what is in the kit,
then every published design's own photo, then the Combo photo last. Picking a
design moves the gallery to that design's photo; zoom and swiping follow, and
people can move between photos freely after picking. Built by the theme
(`inc/design-picker.php`, `assets/sw-product.js`), so a new design joins the
gallery the day it is published.

Regular price on every kit is ₹1,099 (singles) and ₹1,449 (Combo), so the
"save ₹100" and struck prices are real.

**How designs work, which is the unusual part.**

- A **single** kit *is* a design. It carries `pa_design` as a plain attribute
  with exactly one term. It is not a variation, because the page is the
  design.
- A **Combo** is "any 2 different designs". The designs are **not**
  variations. They are chosen on the page and written onto the cart line and
  then the order line. This is deliberate: as variations, ten designs would
  mean 45 pairs and 90 variations. As line data, the Combo stays at two
  variations forever.
- Two of the same design in one Combo is **refused**, because a Combo has two
  hoops and two fabrics but **one shared needle**. Someone wanting two
  complete kits buys two singles.

**Adding a design is five steps** and touches nothing else. The grid, the
sibling links and the Combo picker all read the published products. See
`ADDING-A-DESIGN.md`.

---

## 3. Buy 2 Get 1 Free

Live right now, switched on with **no end date**.

- Every kit in the Punch Needle Kits category counts as one unit. A Combo
  counts as one unit. Quantity counts.
- For every **3 units**, the **lowest priced unit is free**.
- Automatic. There is no code to type.
- Store credit **cannot** be combined with it. The cart says so:
  *"Your store credit is saved for next time. It cannot be used with Buy 2
  Get 1 Free."*

**How it works: a coupon the site applies by itself.** The code is
`buy2get1free`; nobody ever types it. A plain discount line was tried first:
the charge came out right, but Razorpay's popup ignored it and showed the full
price. The popup only understands coupons, so the cart carries this one and
the popup re-applies it: it shows "₹999 saved with buy2get1free" and charges
the discounted total. The amount is worked out fresh each time from the cart
or the order (`inc/offer-b2g1.php`).

There is also a coupon post called **buy2get1free** in Marketing → Coupons,
with an amount of ₹0. It exists only so the offer appears in the popup's
coupon list with the line "Add any 3 kits. The lowest-priced one is on us."
**Do not edit or delete it.** The switch below publishes and hides it.

Switch and end date: **Settings → General → Buy 2 Get 1 Free**.

---

## 4. Stock, which is counted in panels

Stock is **not** counted in kits. It is counted in **printed design panels**.

**Where to change it: WooCommerce → Design stock.** The menu carries a count
of designs that have run out. Each design shows panels left, a status of In
stock, Low (5 or fewer) or Out of stock, and which kits need it. Saving tells
you what changed, from and to.

Designs are **grouped by the product category of the kits that use them**.
Today that is one group, Punch Needle Kits. A second product line gets its own
group with nobody editing any code, because the grouping is read from the
catalogue. A design no kit uses yet appears under "Not used by any kit", so a
design added today is never invisible.

**WooCommerce's own stock fields are not used.** There is no Products →
Inventory number to set and no stock field on the kits, because a kit's
availability is worked out from the panels it needs rather than stored on the
kit. Until 6 November 2026 this was a field on Settings → General, which was
impossible to find.

- A single kit uses **one** panel of its design.
- A Combo uses **one panel of each** of the two chosen designs.

On 9 November 2026: Butterfly Bloom 40, You Got This 45, Mountain Escape 45,
and Dino-mite, Lovebug, Purrfectly and Cosmic Dreams 50 each.

A kit becomes unavailable on its own when any design it needs hits zero, and
the Combo stops offering that design in the picker.

**What the number means.** Panels are taken the moment an order is **paid**,
not when it is dispatched, and given back if it is cancelled or refunded. So
the figure on the screen is what is **free to sell**, not what is physically
in the room: panels for orders you have not yet packed have already been
deducted. To know what you physically hold, add the panels in orders that are
paid but not yet dispatched.

**Separately** there is a launch counter, "We launched with 100 Punch Needle
Kits, and only **37** left". That is a single marketing number in Settings,
unrelated to the panel counts. The two will drift apart; that is expected.

---

## 5. How somebody buys

1. Lands on the homepage, the kits page, or a design page.
2. **Join popup** may appear after two clicks or two screens of scrolling
   (see section 9). It never opens over the side cart or the payment popup.
3. On a kit page: picks with or without needle. On the Combo, picks two
   designs; the main photo and thumbnails follow the picks.
4. **Add to cart** opens the **side drawer**, not the cart page. The bag icon
   and the phone bar's bag open the same drawer.
5. **Buy now** adds the kit to whatever is already in the cart and opens
   Magic Checkout for the whole cart.
   *Why ours and not Razorpay's: Razorpay's own Buy now empties the cart and
   adds one kit, losing anything already there and the Buy 2 Get 1 Free with
   it, and it skips the form so a Combo's two designs never reach the order.*
6. Magic Checkout collects address and payment. Prepaid only: UPI, cards,
   netbanking. **No Cash on Delivery.**
7. Order is created in WooCommerce as **Processing**.

**Guest checkout is off.** An account is created at checkout automatically.

### What the shopper sees along the way

- **Top strip:** one still, bold line, "Buy 2 Get 1 Free | Free Shipping
  Across India" while the offer runs. With the offer off it shows the usual
  lines from Appearance → Customize → header HTML 1.
- **Kit cards on a phone:** the photo fills the card, the name is small, and
  the price reads "From ₹899" (Combo "From ₹1,249"). Desktop cards keep both
  needle prices.
- **Kit page:** the offer card ("Grab the offer before it ends", "BUY 2 KITS,
  GET 1 FREE", "No code needed | Auto-applied at checkout"), nothing in it
  clickable. Under it, **You May Also Like**: three kits, the Combo first,
  then Lovebug, Purrfectly and Butterfly Bloom, skipping the page you are on.
  That order is `SW_ALSO_FIRST` in `inc/design-picker.php`.
- **Side cart:** "Shop More, Save More", a 1 / 2 / FREE progress bar and the
  nudge line; each kit as a card with − and +, a bin, the struck price and
  "% off"; the free kit at ₹0 with a "1 FREE" tag; suggested designs with a
  one-tap "+ With needle / + Without needle"; then Subtotal, Buy 2 Get 1 Free,
  Shipping FREE and Total in one column.
- **Phone bottom bar:** home, bag and account. While the cart has something
  in it, the bar becomes bag, total to pay and **View cart**.
- **Reviews:** one card at a time on a phone, moving on by themselves until
  somebody touches them.
- **`/checkout/` is never shown.** WooCommerce's long form is only reachable
  from the abandoned cart emails; arriving there opens the side cart with
  Magic Checkout instead. Thank-you and pay pages are untouched.
- **A paid order stops every reminder for that email.** The abandoned cart
  plugin cleared only one of a person's carts; the theme clears all of them
  (`inc/side-cart.php`).

---

## 6. Orders: the statuses and what each one sends

| Status | Means | Sends |
|---|---|---|
| Pending | started, not paid | nothing |
| **Processing** | paid | E1 order confirmation, with PDF invoice |
| **Dispatched** | you posted it | E2, with tracking |
| **Completed** | **delivered** | E3, support only. Then E4 and the coupon 48 hours later |
| Cancelled | you cancelled | admin alert |
| Refunded | you refunded | E6 |
| Failed | payment failed | E_fail to customer, alert to admin |

**Dispatched is a Soul Wave status, not a WooCommerce one.** It exists so the
tracking email is separate from the delivered email.

**To dispatch:** open the order, fill **Courier**, **Tracking number** and
**Tracking link** in the Soul Wave box, then set the status to Dispatched. The
email will not send without the tracking link.

**Completed means delivered**, not posted. Marking an order Completed when you
post it sends "your kit should have reached you" while it is still in a van,
and starts the check-in clock early.

Nothing marks it for you. There is a setting that would complete dispatched
orders automatically after a number of days, and it is **switched off on
purpose**: a parcel that takes 14 days would have been told it had arrived on
day 7, and its coupon would have started counting down against empty hands.
Only the courier knows when a parcel landed, and Shadowfax is run by hand, so
a person marks it.

### What happens after Completed

1. **E3 and W3 go out.** Support only: it has arrived, here is how to get
   help if it has not arrived well.
2. **48 hours later, if no complaint is open**, the coupon is created and
   **E4** goes out carrying it. Then you send **W4** by hand.
3. **The four weekly check-ins** begin on the Saturdays that follow.

### The complaint hold

If a complaint comes in, tick **A complaint is open** in the Complaint hold
box on the order. While it is ticked, **E4, W4 and every weekly check-in are
held**. Untick it when the issue is sorted and the sequence continues from
where it stopped: the customer still gets E4, W4 and all four check-ins.
Nothing is skipped, it is only delayed.

48 hours rather than 24, because complaints arrive on WhatsApp rather than in
WordPress and somebody has to open the hold by hand. A message at 11 PM used
to have to be acted on before breakfast.

**Every order on hold is listed in a warning at the top of the orders
screen**, so an order cannot sit frozen and forgotten.

**Checkout drafts:** the orders list will show rows with status
`checkout-draft`. Those are abandoned Magic Checkout attempts, not orders.
There were 29 of them on 9 November 2026 and **zero real orders**.

---

## 7. Every email the shop sends

Eight to the customer, plus admin alerts. All send from
`orders@soulwave.co.in`, all reply to `hello@soulwave.co.in`, and every
order-related one is **Bcc'd to soulwave.support@gmail.com**.

| | When it goes | Where the words live |
|---|---|---|
| **E1** Order confirmation | on payment | `woocommerce/emails/customer-processing-order.php` |
| **E2** Dispatched | you set Dispatched | `woocommerce/emails/sw-dispatched.php` |
| **E3** Delivery and support | you set Completed | `woocommerce/emails/customer-completed-order.php` |
| **E4** Thank you + coupon | 48h after E3, no complaint open | `inc/followup-emails.php` |
| **E5** Coupon reminder | day 75 of 90 | `inc/store-credit.php` |
| **E6** Refund processed | you refund | `woocommerce/emails/customer-refunded-order.php` |
| **E7** Sign-in code | they ask for one | `inc/otp-login.php` |
| **E8** Club welcome | they join the popup | `inc/followup-emails.php` |

**The full text of all eight is in Appendix A**, and the three abandoned cart
emails are in Appendix B.

### One footer, on every email

> Questions? Reply to this email or **WhatsApp us**. We reply the same day,
> Monday to Saturday, 11 AM to 7 PM. Messages that come in late in the
> evening or outside these hours get a reply the next working day.

It is a filter in `inc/email-copy.php`, not text typed into WooCommerce →
Settings → Emails, so it travels with the theme and cannot be different on a
rebuilt site. Every email goes through WooCommerce's shell, ours included, so
one filter covers all eight.

**No other contact line appears in any email body.** The review button and the
unboxing video button are not contact lines and stay.

### The invoice

Attached to **E1 only**. It is the email about the money. E2 is about
tracking and E3 is about support, and neither needs a second copy. Changed at
WooCommerce → PDF Invoices → Documents → Invoice → Attach to.

### Where Buy 2 Get 1 Free is mentioned

**Every mention outside the shop is generated, never typed.**
`sw_b2g1_email_block()`, `sw_b2g1_wa_line()` and
`sw_b2g1_credit_clash_line()` in `inc/offer-b2g1.php` all return nothing when
the offer is off, so the copy disappears the day you switch it off or its end
date passes.

- **E8**, the club welcome, carries the offer block.
- **Nothing else does.** E1 to E7 and W1 to W9 do not mention the offer, and
  do not mention that store credit cannot be combined with it either. Only
  one offer ever applies: the customer takes whichever is better for that
  order. **The cart says so at the moment somebody actually tries**, which is
  where it belongs. Repeating the rule in every message makes it read like a
  catch.
- **The 72 hour abandoned cart email** mentions it (the other two do not), but
  it lives in the plugin and **cannot switch itself off.** When the offer ends, that line must be
  removed by hand. See `ABANDONED-CART-COPY-TO-PASTE.md`.

The rule exists because of Super Combo: it was typed into the 24 hour
abandoned cart email, the product was deleted on 16 October, and the email
promised it to customers for three weeks. Subjects live in `inc/email-subjects.php`. **Anything typed into WooCommerce →
Settings → Emails overrides them**, so that screen is the safe place to change
a subject without touching code.

**Admin alerts** (new order, cancelled, failed) have **no recipient of their
own set**, so all three fall back to the site's Administration Email Address,
which is `Soulwavekits@gmail.com`, the old Gmail. Change it in one place at
**Settings → General → Administration Email Address**, or give each email its
own recipient in **WooCommerce → Settings → Emails**.

### The three abandoned cart emails

Separate system, in the Cart Abandonment Recovery plugin, **not** in the theme.
Edit at **WooCommerce → Cart Abandonment**.

| | Subject |
|---|---|
| 1 hour | Your evening could look a little different |
| 24 hours | You won't be doing this alone |
| 72 hours | Is this for me? (Yes, it is) |

A cart counts as abandoned **15 minutes** after the last activity. To date:
33 carts captured and 36 emails sent, as of 9 November 2026.

**Two ways a cart is captured:**
1. Somebody types their email into Magic Checkout and leaves.
2. A **club member** adds to the cart and leaves. We write their cart into the
   plugin's table ourselves (`inc/member-cart-capture.php`), because the
   plugin only watches the checkout page.

For a club member who just joined, the **1 hour email is skipped**, because
the club welcome has only just landed. The 24 and 72 hour ones still go.

---

## 8. WhatsApp, which is run by hand

There is no WhatsApp API. Everything is pre-written and sent with one tap.
The same wording is what would be submitted to Meta later, so none of it is
throwaway.

### On each order screen: "Send on WhatsApp"

Every message arrives with that customer's name, order number, tracking link
and coupon already filled in.

| | What it is | Quick replies to set up in WhatsApp Business |
|---|---|---|
| **W1** | Order confirmed | |
| **W2** | Dispatched, with tracking | |
| **W3** | Delivered + coupon | Arrived safely 👍 / Something is wrong |
| **W4** | Check-in preference, gift question | It is for me / It is a gift |
| **W7** | Check-in 3 and review | Leave a Review / Tell Us Here |
| **W9** | Coupon reminder | |

**The full text of every message is in Appendix C.**

### The Saturday queue: WooCommerce → Check-ins

Four weekly check-ins per customer, **Saturdays at 16:00**.

- Kit delivered **by Wednesday** → first check-in that Saturday.
- Delivered **Thursday onwards** → starts the following Saturday.

The screen lists everyone due, with the right message for their week, an
**Open WhatsApp** button and a **Mark sent** button.

W3 and W4 are deliberately separate messages on separate days: W3 asks whether
it arrived, W4 asks the gift question.

### Gifts

If a customer says the kit is a gift, fill in the **This kit is a gift** box on
their order: recipient's name, WhatsApp number, and tick that they agreed.

From then on the **four weekly check-ins and the review ask go to the
recipient**. Order updates, the delivery check and the coupon stay with the
buyer. A number that is not an Indian mobile is refused with a note on the
order, because a typo here messages a stranger.

---

## 9. The club, accounts and signing in

**No customer anywhere on this site uses a password.**

### The join popup

Appears after **two clicks, or two full screens of scrolling**, and never
over the side cart or the payment popup. Closed once, it stays away for the
rest of that visit; joined, it never shows again on that browser. Asks for mobile number and email,
plus a consent tick. No name, deliberately.

- Indian mobile validated (10 digits, starts 6 to 9).
- Email checked for a real mail server, and throwaway domains refused.
- Honeypot field and rate limits: 30 attempts and 5 completed joins per IP
  per hour.
- Fires **Lead** / **generate_lead** only. Never AddToCart or Purchase.

**A new address** gets an account, is **signed in immediately** (remembered
for 14 days, like signing in with a code), and sees
*"Welcome to the Soul Wave Club. You are signed in, so carry on shopping."*

**An address that already has an account** is **never signed in** and nothing
on that account is touched. It sees *"You are already a Soul Wave Club member.
Welcome back!"* and a **Sign in with a code** button, which opens the sign-in
page with their email filled in and the code already sent.
*This matters: the form proves nothing, so signing in on a typed address would
hand over somebody's order history.*

### Signing in later

`/my-account/` asks for an email and sends a **six digit code**, valid ten
minutes, three codes per address per hour and ten per connection per hour. An unknown email creates the
account, because the page promises "sign in or create your account".

The account has exactly two tabs: **Orders** and **Profile** (name, email,
phone, address, marketing preferences). No cart history, by choice.

**The admin login is different.** `/wp-admin` still uses a username and
password. Removing passwords applied only to customers.

---

## 10. Store credit

| | |
|---|---|
| Earned on | the **first order only**, per email address |
| Amount | **₹150**, flat, whatever they bought |
| Created when | **48 hours after delivery**, with E4, and only if no complaint is open |
| Valid | **90 days**, single use, locked to that email |
| Stacking | impossible, it is marked individual use |
| With Buy 2 Get 1 Free | cannot be combined |

**It is created by the thank-you trigger, not by a status change and not by
the act of sending.** That matters: if the email fails, the coupon still
exists, W4 can still quote it and the day 75 reminder still works. A failed
send costs an email, not the whole thank-you. It also means the 90 days start
when the customer actually has the coupon.

It became a flat amount on 6 November 2026. It used to be ₹100, or ₹150 if
the order held a Combo, and that inverted once Buy 2 Get 1 Free arrived:
three singles cost ₹1,998 and earned ₹100, while one Combo cost ₹1,349 and
earned ₹150, so spending more earned less. A flat amount cannot do that, and
it gives one figure to state everywhere.

Change it in `inc/store-credit.php` (`sw_credit_amount`, default 150) or by
setting the `sw_credit_amount` option. No email has the figure typed in, so
nothing else needs editing.

The customer never types the code: the button in the email applies it. They
can also find it in **Orders** on their account, and Magic Checkout offers it
automatically once they enter their email.

"First order only" is decided by **whether that address has already been given
a credit**, not by comparing order dates. Dates broke when a later order was
completed before an earlier one, and paid twice.

Day 75 of 90, **E5** reminds them with their real amount and the three most
recently added kits.

---

## 11. Reviews

**Today: 12 reviews, all 5 stars**, carried in the product schema so they show
as stars in search results.

| Product | Reviews |
|---|---|
| Combo | 2 |
| Butterfly Bloom | 4 |
| You Got This | 3 |
| Mountain Escape | 3 |

### Where a visitor sees them

- **Homepage**: the "What Soul Wave Artists Say" carousel.
- **Product pages**: a review section lower down, plus star ratings in the
  schema.
- Both are saved Elementor blocks, so they are edited in one place:
  **Templates → Saved Templates → SW - Review Carousel** and
  **SW - Product Reviews**.

### How more reviews arrive

1. **E4**, 48 hours after an order is marked Completed, asks for a Google
   review and links to the Google review page.
2. **W7**, the third weekly WhatsApp check-in, asks again with a
   "Leave a Review" quick reply.

Both are deliberate: most people ignore the email, and the ones who would
review often need asking twice.

### Adding or editing a review yourself

**WooCommerce → Reviews** (or **Comments**). You can add one with
**Comments → Add new**, set the product as the post, and set a rating in the
review meta.

Settings today: reviews are **open**, ratings **on**, and **verified owner is
not required**. That last one means a review can be left by anyone, which is
why the ones on the site were added deliberately rather than collected.

### Replying

**WooCommerce → Reviews → Reply.** The reply appears under the review on the
product page. There is no notification email set up for new reviews, so check
that screen when you ask for reviews.

---

## 12. Complaints, returns and support

**Everything funnels to WhatsApp**, `wa.me/919082079985`, which is a real
person, Monday to Saturday, 11 AM to 7 PM, with a 24 to 48 hour reply promise
outside those hours.

### The policy, in short

- **No returns, refunds or cancellations for change of mind.** Each kit is
  prepared per order.
- Damaged, missing or incorrect: **contact within 3 days of delivery** with a
  **continuous unboxing video**.
- Without an unboxing video a damage claim may not be accepted.
- If Soul Wave cannot fulfil, a **full refund** to the original payment
  method.

Full page: `/returns-and-refunds/`.

### Where the customer is told

- **E1** and **E2** both ask them to record a continuous unboxing video.
- **E3** has a **Send My Unboxing Video** button that opens WhatsApp with the
  message started, and says "within 3 days of delivery".
- **W3** says the same on WhatsApp.
- The floating WhatsApp button sits on every page.

### How to actually refund

**Both halves, or the customer gets nothing.**

1. **WooCommerce → Orders →** open it → **Refund** → amount → **Refund
   manually**.
2. **dashboard.razorpay.com → Transactions → Payments →** find it →
   **Refund**.

Razorpay takes **5 to 7 working days** to reach their bank. Tell them.

Afterwards the design panels return to stock automatically, and E6 goes out.
If an unused store credit coupon was attached to that order, delete it in
**Marketing → Coupons**.

---

## 13. What the site tells machines

| | |
|---|---|
| **Schema** | Product with sku, brand, price, availability, aggregateRating; FAQPage; BreadcrumbList; Organization; ItemPage; CollectionPage |
| **FAQ questions in schema** | 10 per product page, 24 on the FAQ page, 7 on the homepage |
| **llms.txt** | 31 questions answered, every kit with prices, the design list read from the catalogue |
| **robots.txt** | 15 AI crawlers welcomed by name, sitemap declared |
| **Sitemap** | `sitemap_index.xml`, 19 addresses on 9 November 2026, all returning 200 |
| **Share previews** | the picture, title and description shown when a link is shared. Kit pages use their own photo. The homepage uses `soul-wave-share.jpg`, 1200×628, cut from the hero photo (Rank Math → Social on the Home page). Eight other pages still share the tall "closing" photo, which apps crop badly: to be replaced, with new descriptions |

The ten questions on each product page include the buy-column accordions
(Who can enjoy Soul Wave, What's inside your kit, Why Soul Wave over others,
Why are we prepaid only, shipping, returns) as well as the four lower down.

**One thing to understand about Rank Math's score.** It reads only the
WordPress editor box. On a product page that is about 90 words, while Google
sees about 2,375. The accordions, FAQs and schema are invisible to it. **The
red dots on product pages are measuring the wrong thing. Ignore them there.**

---

## 14. Tracking and cookie consent

| | |
|---|---|
| GA4 | `G-F0SBL2GS4V` |
| Meta Pixel | `28412561151665949` |
| Microsoft Clarity | `x5tip0hdrc` |

Events sent: ViewContent, AddToCart, InitiateCheckout, Purchase (deduplicated
so a reload cannot double count), and Lead from the join popup.

**Nothing loads until the visitor accepts cookies.** The banner and the
tracking both decide **in the browser**, not when the page is built. This is
not a style choice: page caching means a page built for one visitor is served
to everybody, and a PHP-side decision silently switched analytics off for
everyone.

Empty any of the three ids in **Settings → General** and that script stops
entirely.

---

## 15. Caching, and the trap that comes with it

**LiteSpeed page caching is on.** Pages are served as photographs up to
**10 hours** old, never 24. Each cached page carries the security token that
Magic Checkout and the join popup need, and those tokens stop working 12 to 24
hours after they are made. Keep the cache time (LiteSpeed Cache → Cache → TTL,
`36000`) under 12 hours or checkout fails on old pages with "Authentication
failed". Response time went from about 0.75s to 0.08s.

- Cart, checkout and account pages are **never** cached.
- A logged-in person is **never** served a cached page.
- Stock changes, paid orders and product saves **purge the cache
  automatically** (`inc/cache-purge.php`), so "only 37 left" cannot go stale.

**If you change something and do not see it:** LiteSpeed Cache → Toolbox →
Purge All, or add `?x=1` to the address to bypass.

---

## 16. Where things are set

**Settings → General** holds the custom ones. The option names are given
because anyone working over WP-CLI needs them, and none of them is guessable:

| On the screen | Option name | |
|---|---|---|
| Google review link | `sw_review_url` | where E4 and W7 send people |
| Google Sheet web app | `sw_sheet_url` | the message log, see section 17 |
| GA4 id | `sw_ga4_id` | empty means that script never loads |
| Meta Pixel id | `sw_pixel_id` | same |
| Clarity id | `sw_clarity_id` | same |
| Offer on | `sw_b2g1_on` | `yes` today |
| Last day (optional) | `sw_b2g1_end` | empty today, so the offer has no end |
| Kits left | `sw_kits_left` | the launch counter, `37` today |

Two more are not on any screen and fall back to code defaults, which is why
`wp option get` reports them as missing: store credit amount
(`sw_credit_amount`, default **₹150**) and validity (`sw_credit_days`, default
90). The amount is flat for every first order, so there is no per-product
figure to look up any more.

**WooCommerce → Design stock**: the panel counts (`sw_design_stock`).
**WooCommerce → Check-ins**: the Saturday queue.
**WooCommerce → Cart Abandonment**: the three emails.
**WooCommerce → Settings → Emails**: subjects and admin recipients.

---

## 17. The Google Sheet, and what it does and does not hold

Set in **Settings → General → Google Sheet web app** (`sw_sheet_url`). The
site posts rows to a Google Apps Script web app, which writes them into the
sheet. Rows are posted **after** the page has been delivered, so a visitor
never waits for Google, and a failure is recorded rather than lost.

There are **two tabs**.

### The "log" tab: every message

One row per message, email and WhatsApp alike.

| Column | What it holds |
|---|---|
| channel | `Email` or `WhatsApp` |
| message | which one it was, for example E1, E4, W3 |
| to | the address or number it went to |
| subject | the subject line, for emails |
| status | `sent`, `sent by hand` for WhatsApp, or **`FAILED`** |
| note | the error, when something failed |

**Failures are the point of this tab.** A WordPress email that fails normally
fails silently. Here it lands as a red `FAILED` row with the reason, so you
find out from the sheet rather than from a customer asking where their order
confirmation went. The three abandoned cart emails are logged here too,
because they go through the same WordPress mailer.

WhatsApp rows appear when **you** press Mark sent. Nothing is logged if you
send a message from your phone without marking it.

### The "people" tab: one row per person

| Column | What it holds |
|---|---|
| email | their email |
| phone | their number |
| name | their name, when we have one |
| source | **`club popup`** or **`order`** |
| ordered | `yes` or `no` |
| orders | how many orders they have placed |
| spent | total spent across those orders |

**Yes, this is your customer list, and yes it includes people who only used
the popup.** They arrive with `source = club popup` and `ordered = no`. When
somebody buys, their existing row is updated rather than a second one added,
so `orders` and `spent` stay current.

Popup joiners usually have **no name**, because the popup asks only for a
number and an email. That is deliberate.

### Three things it does not hold

Worth being precise about, because it is easy to assume this sheet is
everything:

1. **Abandoned carts are not in it.** A person only gets a row when they join
   the club or when an order reaches Processing, which means paid. The 33
   people who started checkout and left are in the **plugin's** table, under
   WooCommerce → Cart Abandonment, and nowhere in this sheet.
2. **It only knows what happened after it was switched on.** It is not a
   backup of your customers, and it is not built from the database. Anyone who
   existed before the sheet was connected is not in it.
3. **It is a report, not a record.** The database is the record. If the sheet
   and WooCommerce disagree, WooCommerce is right.

For that reason the sheet is a convenience, not a backup. The backup is
section 20.

### If rows stop appearing

Check the web app URL in Settings is still right, and that the Apps Script
deployment is still "anyone can access". A redeployed script gets a **new
URL**, and the old one quietly stops working.

---

## 18. The code map

All custom code is in `wp-content/themes/soulwave-child`. Every file opens
with a comment saying what it does and, where it matters, why.

| File | Holds |
|---|---|
| `product-page.php` | the kit page: accordions, circles, FAQs, schema, offer block |
| `design-picker.php` | the Combo's two-design picker, You May Also Like |
| `side-cart.php` | the drawer, and our own Buy now |
| `offer-b2g1.php` | Buy 2 Get 1 Free |
| `store-credit.php` | the coupon, start to finish, and E5 |
| `followup-emails.php` | E4, E8, and the latest-kits block |
| `orders.php` | the Dispatched status and its email |
| `checkins.php` | the Saturday queue |
| `whatsapp-manual.php` | every WhatsApp message |
| `gift-recipient.php` | redirecting check-ins to a gift recipient |
| `design-stock.php` | panel counting |
| `join-popup.php` | the club popup, validation, auto sign-in |
| `otp-login.php` | signing in with a code |
| `member-cart-capture.php` | club members' abandoned carts |
| `consent.php` | the cookie banner and the tracking it gates |
| `tracking-events.php` | Pixel and GA4 events |
| `cache-purge.php` | clearing the cache when numbers change |
| `sheet-log.php` | the Google Sheet |
| `llms-txt.php` | what AI engines read |
| `faq-data.php` | the FAQ copy, used by the page, the schema **and** llms.txt |
| `schema.php` | structured data |
| `redirects.php` | old addresses that must keep working |
| `harden.php` | XML-RPC closed |

**Two rules that are not obvious:**

- `inc/faq-data.php` is the **only** place FAQ copy should be edited. The FAQ
  page, the schema and llms.txt all read it. Editing the page alone makes them
  disagree.
- **Never run `build-home.php`** in the build scripts. It rebuilds the
  homepage from September files and would erase every edit since.

---

## 19. Copy rules, which are absolute

These apply to every word on the site, in every email and every WhatsApp
message.

1. **No em dashes and no en dashes.** Ranges are written "5 to 7".
   WordPress itself turns " - " into an en dash, so there is a filter that
   puts the hyphen back.
2. **"Punch Needle" is always capitalised.**
3. **No health, mental health or therapeutic claims.** Ever.
4. **Do not invent copy.** If an asset or a line is missing, use a tasteful
   placeholder and say so.
5. Support hours are **Monday to Saturday, 11 AM to 7 PM**, replies within
   24 to 48 hours outside those.
6. Delivery is **5 to 7 days** after dispatch; dispatch is **24 to 48 hours**
   on working days.

---

## 20. Where everything is saved

Two GitHub repositories, each with one job. Nothing important should live only
on a laptop.

| Repository | Holds |
|---|---|
| `urvivira45/Soul-Wave` | this SOP and every other document, the landing page |
| `urvivira45/soulwave-ecom` | the theme: all the code that runs the shop |

The theme used to have **no remote at all**. Its working copy is the LocalWP
folder, `~/Local Sites/soulwave/app/public/wp-content/themes/soulwave-child`
(see "LocalWP stays" below). A second clone, `/Applications/Soul Wave Theme`,
was made on 5 November and is **not** used: do not edit or deploy from it.

### Deploying a code change

```
cd ~/"Local Sites/soulwave/app/public/wp-content/themes/soulwave-child"
./tools/pull-from-live.sh     # has live drifted ahead of you?
# edit, then:
git add -A && git commit -m "what changed and why"
git push
./tools/deploy.sh             # dry run, shows what would change
./tools/deploy.sh --go        # actually send it
```

Then **LiteSpeed Cache → Toolbox → Purge All**.

`deploy.sh --go` refuses to run with uncommitted changes, so GitHub always
records exactly what is on the live site. It backs the live theme up first.

### What GitHub does not protect, which is most of the shop

This is the important part, because it is easy to believe the site is safe
once the code is on GitHub. It is not.

Neither repository contains:

- the **database**: every order, customer, review, store credit coupon,
  abandoned cart row, check-in record, **every Elementor page layout**, and
  every setting in section 16
- the **uploads** folder: all product photography
- **plugin settings**, including the three abandoned cart emails

If the server were lost tomorrow, the repositories would rebuild the theme and
nothing else. The pages themselves live in the database as Elementor JSON.

So the code is version controlled, and the shop is not.

### MilesWeb's backups, confirmed 6 November 2026

**They exist.** Confirmed in mPanel → Backups and with MilesWeb support:

| | |
|---|---|
| Frequency | **daily**, automatic, around 18:35 |
| Retention | **7 days only**, then overwritten |
| Contents | files (788MB) **and the database**, 0 mailboxes |
| Restore | yourself, from **mPanel → Backups**, whole account or specific files |
| Plan | Premium, paid until 12 October 2027 |

Nothing of this is visible from inside the server, which is why the earlier
check found nothing: `/backups` there is empty, cron is unavailable because
the site runs in a container, and no backup tool is installed. The backups are
taken from outside the container. **Do not conclude from the server that there
are no backups.**

**The limit that matters is 7 days.** A problem noticed on day 8, a bad edit,
a deleted page, a corrupted import, is gone as far as MilesWeb is concerned.
Retention, not existence, is the real exposure for a shop, and it is why the
weekly copy below still matters.

### Taking your own backup

This is the one you control. It reads from the server and writes to the
laptop, so it needs no write access on the server:

```bash
cd "/Applications/Soul Wave Backups" && D=$(date +%Y-%m-%d-%H%M) && ssh soulwave1@45.199.139.29 'cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html && wp db export - 2>/dev/null' | gzip > "soulwave-db-$D.sql.gz" && ssh soulwave1@45.199.139.29 'cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html/wp-content && tar -czf - --exclude="._*" uploads 2>/dev/null' > "soulwave-uploads-$D.tar.gz" && tar -tzf "soulwave-uploads-$D.tar.gz" >/dev/null && echo "both OK"
```

The first copy was taken on 5 November 2026 and verified: 73 tables in the
database, and 300 files in the uploads archive against 300 real files on the
server. It lives in `/Applications/Soul Wave Backups`. The database is about
1.5MB gzipped and the uploads about 30MB, so a copy costs almost nothing.

**Take one before anything risky**, and once a week while the shop is taking
orders. Orders and customers only exist in the database.

**Plugins are not included and do not need to be**: they are 310MB and can be
downloaded again. Their *settings* are in the database, which is backed up.

**Test a restore at least once.** LocalWP is the natural place: import the
dump into the local site and see the orders appear. A backup nobody has ever
restored is not yet known to work.

### LocalWP stays

LocalWP is **kept**, and it is where changes are made. The working copy of
the theme is at
`~/Local Sites/soulwave/app/public/wp-content/themes/soulwave-child`, and as
of 5 November 2026 that folder is a git repository with a remote. It used to
have 92 commits and no remote at all, so the entire history of the site's code
existed on one laptop.

Every change now lands in three places: LocalWP where you made it, GitHub when
you push, and the live site when you deploy. That is the double backup.

**On keeping the laptop light.** The whole git history is **4.6MB**. Keeping
only the latest commit locally and leaving the rest on GitHub would save about
4MB, and would cost the ability to look back or roll back without internet. It
is not worth doing. The weight on the laptop is LocalWP itself, around 460MB,
and almost none of that is the theme: it is WordPress, the plugins and a copy
of the uploads. If space becomes a problem, that is where to look.

**One rule, because it is the one way to lose work:** there must be only one
working copy. Edit in LocalWP, nowhere else. Two folders with the same repo in
them is how a day's work gets overwritten.

**What LocalWP is not.** Its database has not been written to since 13 October
and it is not a copy of the live shop: it holds no real orders, customers or
reviews. It is a place to try code, not a backup. The backup is "Taking your own
backup" above.

---

## 21. What is deliberately not built

So nobody goes looking for it:

- **No WhatsApp API.** Every message is sent by hand from a prepared link.
- **No Cash on Delivery.** Prepaid only, by choice.
- **No international shipping.** There is a checkout guard that blocks it.
- **No passwords for customers.** Codes only.
- **No cart history on the account page.** Orders and Profile only.
- **No automatic courier integration.** Shadowfax is run manually.
- **No subscription or loyalty points system.** Store credit only.

---

## 22. Known gaps, as of today

Honest list of what is unfinished.

1. **The six Instagram reel links on the homepage are placeholders.** They
   point at `instagram.com/reel/PASTE-REEL-1-LINK` through `-6-`, so a visitor
   clicking one gets an Instagram error. **This is the most visible broken
   thing on the site.** Product pages carry no reel links at all, so they are
   not affected: the "SW - Product Reel Bubbles" saved template exists but is
   not placed on the live product page.
2. **Admin order alerts go to `Soulwavekits@gmail.com`**, the old Gmail,
   rather than an address that is watched. They inherit it from the site's
   Administration Email Address, because no recipient is set on the emails
   themselves.
3. **No real order has ever been placed.** Everything is tested
   piece by piece; the full path from payment to invoice to store credit has
   not been proven end to end once.
4. **Shadowfax is not written down.** Box weights and the manual dispatch run
   are still only in Urvi's head.
5. **Razorpay keys have not been rotated** since eight characters of the
   secret appeared in a chat transcript on 13 October.
6. **The theme's `.git` folder is on the live server**, 5.8MB of it, at
   `wp-content/themes/soulwave-child/.git`. That is the entire source history
   in a web-served directory. Requesting it from outside currently returns
   403, but **there is no rule in `.htaccess` producing that**: it is
   LiteSpeed's default handling of dotfiles, so it is not a guarantee. It has
   no function on a web server. Delete it.
7. **696 macOS `._` files** on the server (counted 9 November 2026). None is
   loaded. The four stale October files once in the theme root are already
   gone. The `.git` folder and the `._` files are excluded from rsync, so they
   must be removed by hand, once:

```
ssh soulwave1@45.199.139.29
cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html/wp-content/themes
tar -czf ~/theme-backup-$(date +%F).tar.gz soulwave-child
cd soulwave-child && rm -rf .git && find . -name '._*' -delete
```

8. *(Fixed.)* The abandoned cart emails no longer mention Super Combo or a
   store credit figure. Super Combo survives nowhere a visitor can see it:
   the home and FAQ pages still carry the words in Elementor's unused
   fallback copy, which is not served, and the 301s in `inc/redirects.php`
   keep their super-combo URLs on purpose so old links still work.
9. **MilesWeb's backups exist and are daily, but are kept for 7 days only.**
   Confirmed 6 November 2026. See section 20. Anything noticed later than a
   week is unrecoverable from the host, so the weekly copy to the laptop is
   still needed. Three questions remain open with MilesWeb: whether the
   backups are stored off the same server, whether the database can be
   restored on its own without restoring the whole account, and what happens
   to them if the account ever lapses.
10. **Share pictures and descriptions for the other pages** (kits page, FAQ,
    About, Contact, policies, blog) are still the old tall photo and the
    original descriptions. Homepage done 9 November 2026.

11. **The live PHP error log is 4MB (9 November 2026) and growing by 1,000 to
    2,000 lines a day.** Nearly all entries are the same Astra theme warning
    (`class-astra-builder-ui-controller.php`, "Trying to access array offset
    on value of type bool"). It is the theme's bug, not ours, and nothing is
    broken by it, but it buries any real error. Worth raising with Astra or
    turning off warning logging.

---

# Appendix A: every email, in full

The actual words, as deployed on 7 November 2026. Where a value is filled in
at send time it is shown in braces, like {first name}.

**Every email ends with the same footer**, so it is written once here rather
than repeated under each one:

> Questions? Reply to this email or **WhatsApp us**. We reply the same day,
> Monday to Saturday, 11 AM to 7 PM. Messages that come in late in the evening
> or outside these hours get a reply the next working day.

"WhatsApp us" is a link that opens the Soul Wave chat. **No other contact line
appears in any email body.** The review button and the unboxing video button
are not contact lines and stay where they are.

---

## E1, Order confirmation

**Sent:** the moment payment succeeds (status Processing).
**Subject:** Your Soul Wave order is confirmed 🌊
**Heading:** Your order is confirmed
**Attached:** PDF invoice. **This is the only email the invoice is attached
to**, because it is the email about the money.

> Hi {first name},
>
> Your Soul Wave order is confirmed! We're so happy you've chosen to create
> something with us.
>
> Here's what you've ordered:
>
> *[order table: items, chosen designs, needle choice, totals]*
>
> Every kit is carefully checked, and we make sure all the materials are in
> place before packing. If your order includes a Punch Needle, we test it
> before it leaves us, too.
>
> Your order will be dispatched within 24 to 48 hours on working days (Monday
> to Friday). Your invoice is attached to this email.
>
> Until then, get ready for a little time to yourself, some colourful yarn,
> and the joy of making something with your own hands.
>
> Weave Your Peace 🌊
> Team Soul Wave

The unboxing video is **not** asked for here. It is asked for in E2, when the
kit is actually moving.

---

## E2, Dispatched

**Sent:** when you set the order to Dispatched. **Will not send without a
tracking link.**
**Subject:** A little something colourful is headed your way 💛
**Heading:** On its way to you

> Your Soul Wave kit has been dispatched! We can't wait for you to open it
> and get started.
>
> *[courier, tracking number, Track My Order button]*
>
> Most orders arrive within 5 to 7 days after dispatch, depending on your
> location.
>
> A small but important reminder: please record a continuous unboxing video as
> you open your package. If anything is missing or damaged, this is the video
> we'll need to help you.
>
> Your kit includes tutorial cards to help you begin. Scan the QR code on the
> video tutorial card to watch anytime.
>
> Your creative moment is almost here!
>
> Weave Your Peace 🌊
> Team Soul Wave

---

## E3, Delivery and support

**Sent:** when you set the order to Completed, which means **delivered**.
**Subject:** Your Soul Wave kit has reached you 🌊
**Heading:** Your kit is here!
**No coupon and no invoice.** This email is purely "it has arrived, here is
how to get help".

> Hi {first name},
>
> Your Soul Wave kit should have reached you by now. We hope everything
> arrived safely!
>
> **[ in a separate highlighted box ]**
>
> > **Need a little help? We're right here!**
> > If anything is missing or damaged, send us your continuous unboxing video
> > within 3 days of delivery. We'll look into it and help you sort it out.
> >
> > *[Send Your Unboxing Video on WhatsApp]*
>
> **Ready to make your first stitches?**
> Scan the QR code on your video tutorial card to get started.
>
> If you feel stuck anywhere while creating, just WhatsApp us. A real person
> from our team will be happy to help you. 💛
>
> We hope you enjoy your first stitches and the little creative moment ahead.
>
> Weave Your Peace 🌊
> Team Soul Wave

---

## E4, Thank you, review and coupon

**Sent:** 48 hours after E3, and **only if no complaint is open.** Always
sends otherwise. **The coupon is created when this trigger fires**, so the
90 days start when the customer actually has it.
**Subject:** A little thank-you from us 💛
**Heading:** Thank you for creating with us 🌼

> Hi {first name},
>
> By now, we hope you've opened your kit, explored the materials, and maybe
> tried your first few stitches.
>
> We'd love to know how it's been so far. Was the kit easy to start with? How
> did you find the materials and the tutorial? Is there anything we could do
> better?
>
> Your feedback helps us improve and helps other beginners know what to expect
> before they try Punch Needle.
>
> *[Share a Google Review]*
>
> **[ in a separate highlighted box ]**
>
> > **A little something for your next creative moment 💛**
> > As a thank-you for your first order, here's ₹150 off your next one.
> > **Code: {CODE}**
> > Valid until: {date}
> >
> > *[Shop with My Coupon]*
>
> This coupon can't be combined with other offers. We'll always apply the
> better one for you at checkout.
>
> Thank you for choosing to create with us. It genuinely means a lot to our
> little team.
>
> Weave Your Peace 🌊
> Urvi
> Founder, Soul Wave

The review button is drawn only when the Google review link is set. **The
email itself always sends.** It used to be cancelled entirely when that field
was empty, which silently cancelled the coupon too.

---

## E5, Coupon reminder

**Sent:** day 75 of the coupon's 90, so 15 days before it expires. Only if the
coupon is unused.
**Subject:** Your Soul Wave coupon expires in 15 days 💛

> Hi {first name},
>
> Remember the coupon from your last order? There's still time to use it!
>
> **Your benefit: ₹150 off**
> {CODE}
> valid until {date}
>
> *[Use My Coupon]*
>
> **Something new to create next**
>
> We've picked three designs we think you'll love:
>
> *[the three most recently published kits, as cards]*
>
> **Buy 2 Get 1 Free**
> Add any 3 kits to your bag and one is on us. No code needed. The offer is
> applied automatically at checkout.
>
> Only one offer applies per order. We'll use whichever saves you more.
>
> Whether it's a new design for you or something for someone you love, your
> next project is waiting.
>
> *[Explore All Designs]*
>
> Weave Your Peace 🌊
> Team Soul Wave

The offer paragraph appears only while the offer is running. **This is the
only marketing email the shop sends.**

---

## E6, Refund processed

**Sent:** when you refund in WooCommerce.
**Subject:** Your Soul Wave refund has been processed
**Heading:** Your refund has been processed

> *[refund amount and order details]*
>
> Your refund has been processed through Razorpay and takes 5 to 7 working
> days to reach your account.
>
> Thank you for giving Soul Wave a try. We hope to create something with you
> another time.
>
> Weave Your Peace 🌊
> Team Soul Wave

This email does **not** move the money. See section 12.

---

## E7, Sign-in code

**Sent:** whenever somebody asks for a code at /my-account/.
**Subject:** Your Soul Wave sign-in code

> Hi there,
>
> Your sign-in code is:
>
> **{123456}**
>
> This code is valid for 10 minutes. If you didn't request it, you can safely
> ignore this email.
>
> Team Soul Wave

The code itself is never stored, only a hash of it. Three codes per address
per hour.

---

## E8, Club welcome

**Sent:** once, when somebody joins through the popup. **Not** sent to people
who get an account by ordering.
**Subject:** Welcome to the Soul Wave Club 🌊
**Heading:** Welcome to the Soul Wave Club

> Hi there,
>
> Welcome to the Soul Wave Club! We're so happy you're here.
>
> Here's what you can look forward to:
>
> - **First access to new designs.** You'll hear about new creations before
>   everyone else.
> - **Special offers.** Occasional offers and little surprises from us.
> - **Creative moments together.** Updates, inspiration, and chances to make
>   something with your hands.
>
> Every Soul Wave kit comes with the materials you need, a step-by-step video
> tutorial, and WhatsApp support whenever you need a little guidance.

**If their cart has something in it:**

> **Still thinking about it?**
> That's completely okay. Your first Punch Needle project should feel
> exciting, not intimidating. Here's what caught your eye:
>
> *[their cart]* *[Return to My Cart]*

**If their cart is empty:**

> **Find a design that feels like you**
>
> *[the three most recently published kits]* *[Explore All Designs]*

**Both versions then carry the offer, while it is running:**

> **Buy 2 Get 1 Free**
> Add any 3 kits to your bag and one is on us. No code needed. The offer is
> applied automatically at checkout.

**and end:**

> We can't wait to see what you create.
>
> Weave Your Peace 🌊
> Urvi
> Founder, Soul Wave

The greeting is "Hi there," because the popup asks only for a number and an
email, so there is no name.

---

# Appendix B: the three abandoned cart emails

**Edited at WooCommerce → Cart Abandonment → Templates**, not in the theme. A
cart counts as abandoned 15 minutes after the last activity.

`{{...}}` are the plugin's own placeholders. All three carry the standard
footer.

**The offer appears in A3 only.** A1 and A2 do not mention it, and the coupon
is never mentioned before a purchase.

**These three cannot switch the offer off by themselves.** The theme's copy
disappears the day the offer ends; this does not. When the offer stops, the
A3 paragraph and its subject have to be changed by hand.

---

## A1, after 1 hour

**Subject:** Your evening could look a little different
**Skipped** for somebody who has just joined the club, because E8 has only
just landed.

> Hi {{customer.firstname}},
>
> Imagine this: a quiet corner, your favourite drink, and a hoop in your
> hands. Soft, colourful yarn slowly filling in your design, one stitch at a
> time, until you are holding something you actually made.
>
> That is what is waiting in your cart.
>
> No supplies to hunt for, no skills needed. Your design is printed and
> ready, every kit is checked before it ships, and shipping is free across
> India.
>
> *[Finish My Order]*
>
> {{cart.product.table}}
>
> Already have a Punch Needle? You can choose your kit without one, too.
>
> Warmly,
> Team Soul Wave

---

## A2, after 24 hours

**Subject:** You won't be doing this alone

> Hi {{customer.firstname}},
>
> The thing most people say before they start is some version of "I am not
> crafty enough."
>
> Here is why that does not matter:
>
> - **You do not need to draw.** Your design is already printed on the
>   fabric. You just follow the lines.
> - **You do not need to choose anything.** We spent over three months
>   testing fabric, yarn and needles together, so everything in your kit is
>   made to work as a set.
> - **You learn by watching.** Step-by-step video tutorials show you exactly
>   what to do, and you can pause and replay them as often as you like.
>
> And whenever you feel stuck, message us on WhatsApp. Send us a photo of your
> piece and a real person from our team will help you sort it out.
>
> Learning something new should feel exciting, not intimidating.
>
> *[Finish My Order]*
>
> Warmly,
> Team Soul Wave

---

## A3, after 72 hours

**Subject:** Is this for me? (Yes, and your third kit can be free)

> Hi {{customer.firstname}},
>
> Two questions we hear a lot: "Am I too old for this?" and "Isn't this more
> of a girl thing?"
>
> The answer to both: no.
>
> 10 or 80, man or woman, if you have a little time, Punch Needle is for you.
> People of all ages are picking it up for the very first time.
>
> Here is what makes it easy for anyone to start:
>
> - **A pen-sized tool.** You already know how to hold it.
> - **Thicker yarn.** You can clearly see your stitches as your design takes
>   shape.
> - **A simple, repetitive motion.** Push the needle into the fabric, lift,
>   and repeat. It gets easier with every stitch.
>
> You do not have to wait until you feel creative, confident, or ready.
> Sometimes, you just have to begin.
>
> **Buy 2 Get 1 Free**
> Add any 3 kits to your bag and one is on us. No code needed. The offer is
> applied automatically at checkout.
>
> *[Finish My Order]*
>
> {{cart.product.table}}
>
> Want a different design, or thinking of gifting one? **See all our designs**
>
> I would love for you to experience your first Soul Wave moment.
>
> Warmly,
> Urvi
> Founder, Soul Wave

---

# Appendix C: every WhatsApp message, in full

All sent by hand. W1, W2, W3, W4, W7 and W9 have a one-tap button on the
order screen, already filled in with that customer's details. W5 to W8 are
the four weekly check-ins, sent from **WooCommerce → Check-ins** on Saturdays
at 16:00.

---

## W1, Order confirmed

Goes out with E1. No unboxing ask: that is W2's job.

> Hi {name}! 🌼 Thank you for your Soul Wave order!
>
> Order {number} is confirmed and will be dispatched within 24 to 48 hours on
> working days (Monday to Friday). We check every kit before packing and test
> the Punch Needle if your order includes one. 💛
>
> Weave Your Peace 🌊
> Team Soul Wave
>
> View your order: {link}

---

## W2, Dispatched

Goes out with E2. **The button is blocked until the tracking link is on the
order.**

> Hi {name}! 💛 Your Soul Wave kit is on its way!
>
> Most orders arrive within 5 to 7 days. Please record a continuous unboxing
> video while opening your package. 📦
>
> Weave Your Peace 🌊
> Team Soul Wave
>
> Track my order: {tracking link}

---

## W3, Delivered and support

Goes out with E3, on delivery. **No coupon**: that travels with W4.

> Hi {name}! 🌼 Has your Soul Wave kit arrived safely?
>
> If anything is missing or damaged, please send us your unboxing video here
> within 3 days of delivery.
>
> Stuck while creating? Just message us here. We are happy to help! 💛
>
> Happy creating! 🌊
> Team Soul Wave

---

## W4, Gift question and coupon

Sent by hand **after E4 has gone out**, because it quotes the coupon E4
created. **The button is blocked until the coupon exists**, and says so. Held
along with E4 if a complaint is open.

> Hi {name}! 🌊
>
> We would love to know, is this kit for you or is it a gift for someone?
>
> If it is a gift, you can share their WhatsApp number (with their permission
> 💛), and we will send the upcoming check-ins and support to them instead.
>
> And here is a little thank-you from us! 💛 Get ₹{amount} off your next order
> with code {CODE}. Valid until {date}.
>
> Happy creating! 🌼
> Team Soul Wave

If they say it is a gift, fill in the **This kit is a gift** box on the order.
See section 8.

---

## W5, Check-in week 1

> Hi {name}! 🌼 Have you had a chance to start your Soul Wave kit?
>
> How are you feeling about it so far? Excited, curious, a little unsure? All
> of it is welcome. 💛
>
> If anything is tricky, send us a photo here and we will help you through
> it.
>
> Weave Your Peace 🌊

---

## W6, Check-in week 2

> Hi {name}! 💛 How is your piece coming along?
>
> We would love to see it! Send us a picture of what you have made so far,
> wherever you are. Half-done counts too. 🌼
>
> Remember, it does not have to be perfect. One stitch at a time.
>
> Weave Your Peace 🌊

---

## W7, Check-in week 3, and the review ask

**Quick replies:** Leave a Review / Tell Us Here

> Hi {name}! 🌼 You have spent a little time creating with Soul Wave now. How
> has it felt for you?
>
> Are you enjoying the process? Anything you would love us to do better?
>
> If you are happy to, we would love a review on Google. It helps other
> beginners take their first stitch. 💛
>
> Leave a review: {Google review link}
>
> Weave Your Peace 🌊

**When the kit was a gift, this greets the recipient**, because they are the
person who made the thing being reviewed. E4's review ask is a different
question, asked of the buyer: whether the kit arrived as it should.

---

## W8, Check-in week 4

> Hi {name}! 💛 It has been a few weeks since your kit arrived.
>
> How is your creation going? Finished, almost there, or taking its time? We
> would love to see a picture either way! 📸
>
> Thank you for creating with us. We are always here if you need us. 🌊
>
> Weave Your Peace
> Team Soul Wave

---

## W9, Coupon reminder

Goes out with E5, on day 75.

> Hi {name}! 💛 Your ₹{amount} Soul Wave coupon is still waiting for you!
>
> Use code {CODE} before it expires on {date} and pick your next design. 🌼
>
> We would love to create with you again! 🌊
>
> Shop now: {link that applies the coupon}

---

## When a number is missing or wrong

The panel says **"No phone number on this order, so nothing can be sent."**
and shows nothing else. A gift recipient's number that is not an Indian
mobile is refused outright, with the reason in red on the order, because a
typo here messages a stranger.

---

## 23. Verified on 9 November 2026

Checked on the live site, not assumed. Where a check needed a test order or
test cart, it was made on the server with all email sending blocked, then
deleted.

| Area | What was checked | Result |
|---|---|---|
| Catalogue | 8 kits load, prices ₹999 / ₹899 (₹1,099 struck), Combo ₹1,349 / ₹1,249 | pass |
| New designs | Dino-mite, Lovebug, Purrfectly, Cosmic Dreams: own photo, own description, no copied reviews, 50 panels, purchasable | pass |
| Combo | picker shows all 7 designs; gallery strip kit contents, designs, Combo last; picking moves the gallery; zoom opens the photo on screen | pass |
| You May Also Like | Combo first, then Lovebug, Purrfectly, Butterfly Bloom, never the page itself | pass |
| Buy 2 Get 1 Free | 3 new kits: ₹2,897 becomes ₹1,998, cheapest free; Magic Checkout popup shows the saving and charges the discounted amount; paid order records the coupon and a refund note | pass |
| Store credit with the offer | refused in cart and in the popup with the saved-for-next-time line | pass |
| Buy now | keeps what is already in the cart; popup opens for the whole cart; a Combo keeps both designs | pass |
| Side cart | add, −, +, bin, suggestions, totals, offer messages, empty state | pass |
| Tracking | ViewContent, AddToCart, InitiateCheckout fire in the browser on cached pages; Purchase fires once with the paid amount | pass |
| Cache | public pages 10 hours; ad links with fbclid / utm served from cache in about 0.05s | pass |
| Payments safety | Razorpay webhook set up; guest orders never attached to a staff account or an unproved popup account | pass |
| Abandoned cart | a paid order clears every pending reminder for that email | pass |
| Crawlers | robots.txt, sitemap, llms.txt (7 designs listed), canonical links, product schema | pass |
| Share previews | kit pages and homepage correct; eight other pages pending | open |
| A real payment | not yet made | open |

What is still open is listed in section 22.
