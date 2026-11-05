# Soul Wave: how the website works

**Read this first.** It describes soulwave.co.in as it actually runs on
5 November 2026. Everything in it was read from the live site, not from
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

Four products. Each is a *variable* product whose only variation is the
needle.

| Product | Slug | With needle | Without needle |
|---|---|---|---|
| Combo Punch Needle Kit | `combo-punch-needle-kit` | ₹1,349 | ₹1,249 |
| Single, Butterfly Bloom | `single-punch-needle-kit-butterfly-bloom` | ₹999 | ₹899 |
| Single, You Got This | `single-punch-needle-kit-you-got-this` | ₹999 | ₹899 |
| Single, Mountain Escape | `single-punch-needle-kit-mountain-escape` | ₹999 | ₹899 |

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

**Why it is a discount line and not a coupon:** Razorpay Magic Checkout strips
every coupon from the order before opening the payment popup. A coupon would
show in the cart and then vanish at payment. Fee lines survive, so the
discount reaches the actual charge.

Switch and end date: **Settings → General → Buy 2 Get 1 Free**.

---

## 4. Stock, which is counted in panels

Stock is **not** counted in kits. It is counted in **printed design panels**,
in **WooCommerce → Design stock**.

- A single kit uses **one** panel of its design.
- A Combo uses **one panel of each** of the two chosen designs.

Today: Butterfly Bloom 10, You Got This 14, Mountain Escape 40.

A kit becomes unavailable on its own when any design it needs hits zero, and
the Combo stops offering that design in the picker.

**Separately** there is a launch counter, "We launched with 100 Punch Needle
Kits, and only **37** left". That is a single marketing number in Settings,
unrelated to the panel counts. The two will drift apart; that is expected.

---

## 5. How somebody buys

1. Lands on the homepage, the kits page, or a design page.
2. **Join popup** may appear after two clicks (see section 9).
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

---

## 6. Orders: the statuses and what each one sends

| Status | Means | Sends |
|---|---|---|
| Pending | started, not paid | nothing |
| **Processing** | paid | E1 order confirmation, with PDF invoice |
| **Dispatched** | you posted it | E2, with tracking |
| **Completed** | **delivered** | E3, with the store credit coupon |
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

**Checkout drafts:** the orders list will show rows with status
`checkout-draft`. Those are abandoned Magic Checkout attempts, not orders.
There are 33 of them today and **zero real orders**.

---

## 7. Every email the shop sends

Eight to the customer, plus admin alerts. All send from
`orders@soulwave.co.in`, all reply to `hello@soulwave.co.in`, and every
order-related one is **Bcc'd to soulwave.support@gmail.com**.

| | When it goes | Where the words live |
|---|---|---|
| **E1** Order confirmation | on payment | `woocommerce/emails/customer-processing-order.php` |
| **E2** Dispatched | you set Dispatched | `woocommerce/emails/sw-dispatched.php` |
| **E3** Delivered + coupon | you set Completed | `woocommerce/emails/customer-completed-order.php` |
| **E4** Review request | 48h after Completed | `inc/followup-emails.php` |
| **E5** Coupon reminder | day 75 of 90 | `inc/store-credit.php` |
| **E6** Refund processed | you refund | `woocommerce/emails/customer-refunded-order.php` |
| **E7** Sign-in code | they ask for one | `inc/otp-login.php` |
| **E8** Club welcome | they join the popup | `inc/followup-emails.php` |

Subjects live in `inc/email-subjects.php`. **Anything typed into WooCommerce →
Settings → Emails overrides them**, so that screen is the safe place to change
a subject without touching code.

The **PDF invoice** is attached to E1, E2 and E3.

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
33 carts captured, **99 emails sent**.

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

Appears after **two clicks** on the site. Asks for mobile number and email,
plus a consent tick. No name, deliberately.

- Indian mobile validated (10 digits, starts 6 to 9).
- Email checked for a real mail server, and throwaway domains refused.
- Honeypot field and rate limits: 30 attempts and 5 completed joins per IP
  per hour.
- Fires **Lead** / **generate_lead** only. Never AddToCart or Purchase.

**A new address** gets an account, is **signed in immediately**, and sees
*"Welcome to the Soul Wave Club. You are signed in, so carry on shopping."*

**An address that already has an account** is **never signed in** and nothing
on that account is touched. It sees *"You are already a Soul Wave Club member.
Welcome back!"* and a Continue shopping button.
*This matters: the form proves nothing, so signing in on a typed address would
hand over somebody's order history.*

### Signing in later

`/my-account/` asks for an email and sends a **six digit code**, valid ten
minutes, three codes per address per hour. An unknown email creates the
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
| Amount | **₹100** for a single kit, **₹150** for a Combo |
| Created when | the order is set to **Completed**, never before |
| Valid | **90 days**, single use, locked to that email |
| Stacking | impossible, it is marked individual use |
| With Buy 2 Get 1 Free | cannot be combined |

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
| **llms.txt** | ~3,600 words, 31 questions answered, all four kits with prices |
| **robots.txt** | 15 AI crawlers welcomed by name, sitemap declared |
| **Sitemap** | `sitemap_index.xml`, 15 URLs, all returning 200 |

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

**LiteSpeed page caching is on.** Pages are served as photographs up to a day
old. Response time went from about 0.75s to 0.08s.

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
| Google Sheet web app | `sw_sheet_url` | where every message is logged |
| GA4 id | `sw_ga4_id` | empty means that script never loads |
| Meta Pixel id | `sw_pixel_id` | same |
| Clarity id | `sw_clarity_id` | same |
| Offer on | `sw_b2g1_on` | `yes` today |
| Last day (optional) | `sw_b2g1_end` | empty today, so the offer has no end |
| Kits left | `sw_kits_left` | the launch counter, `37` today |

Two more are not on any screen and fall back to code defaults, which is why
`wp option get` reports them as missing: store credit amount
(`sw_credit_amount`, default ₹100) and validity (`sw_credit_days`, default 90).
The Combo's ₹150 is set in `inc/store-credit.php`, not in an option.

**WooCommerce → Design stock** — panel counts per design (`sw_design_stock`).
**WooCommerce → Check-ins** — the Saturday queue.
**WooCommerce → Cart Abandonment** — the three emails.
**WooCommerce → Settings → Emails** — subjects and admin recipients.

### The Google Sheet

Every message the site sends, and every WhatsApp you mark as sent, is written
to a Google Sheet through an Apps Script web app. Two tabs: **log** (every
message, colour coded, red for failures) and **people** (one row per person,
with a Source column saying `club popup` or `order`).

Rows are posted **after** the page is delivered so visitors never wait, and
failures are recorded rather than vanishing.

---

## 17. The code map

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

## 18. Copy rules, which are absolute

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

## 19. Where everything is saved

Two GitHub repositories, each with one job. Nothing important should live only
on a laptop.

| Repository | Holds |
|---|---|
| `urvivira45/Soul-Wave` | this SOP and every other document, the landing page |
| `urvivira45/soulwave-theme` | the theme: all the code that runs the shop |

The theme used to have **no remote at all**, and its 93 commits sat inside
`~/Local Sites/soulwave/app/public/wp-content/themes/`, a folder due to be
deleted. It now lives at `/Applications/Soul Wave Theme`.

### Deploying a code change

```
cd "/Applications/Soul Wave Theme"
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

So the code is version controlled, and the shop is not. The gap is closed by
host backups:

1. **Confirm MilesWeb's backups exist and know their retention.** This is the
   one that matters and it has never been checked. Ask them: how often, how
   many days kept, and can you restore a single database yourself.
2. **Take your own copy periodically**, because a host backup you cannot
   restore without a support ticket is not a backup you control:

```
ssh soulwave1@45.199.139.29 'cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html && wp db export ~/sw-db-$(date +%F).sql && tar -czf ~/sw-uploads-$(date +%F).tar.gz wp-content/uploads'
```

Then download them. A database dump is small; the uploads are the bulk.

### LocalWP

**No longer the source of anything.** Its database has not been written to
since 13 October, so it stopped being a test environment well before it was
retired. Deleting the LocalWP site frees about 460MB and loses nothing, **now
that the theme has been copied out**.

Be clear about the consequence: there is no test environment any more. Code
changes go from the editor to the live site. `deploy.sh`'s dry run and backup
are what stand in for one, and that is thinner than a staging site. If the
shop starts taking real orders, a staging site is worth having.

---

## 20. What is deliberately not built

So nobody goes looking for it:

- **No WhatsApp API.** Every message is sent by hand from a prepared link.
- **No Cash on Delivery.** Prepaid only, by choice.
- **No international shipping.** There is a checkout guard that blocks it.
- **No passwords for customers.** Codes only.
- **No cart history on the account page.** Orders and Profile only.
- **No automatic courier integration.** Shadowfax is run manually.
- **No subscription or loyalty points system.** Store credit only.

---

## 21. Known gaps, as of today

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
7. **401 macOS `._` files** on the server, and **four stale October files in
   the theme root** (`sw.css`, `account-page.php`, `design-picker.php`,
   `otp-login.php`). None is loaded: the theme enqueues `assets/sw.css` and
   requires `inc/*.php`. They are leftovers from early deploys that had no
   `--delete`. The next `./tools/deploy.sh --go` removes the four stray files
   on its own. The `.git` folder and the `._` files are excluded from rsync,
   so they must be removed by hand, once:

```
ssh soulwave1@45.199.139.29
cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html/wp-content/themes
tar -czf ~/theme-backup-$(date +%F).tar.gz soulwave-child
cd soulwave-child && rm -rf .git && find . -name '._*' -delete
```

8. **MilesWeb's backups have never been verified.** See section 19. This is
   the largest single risk to the shop, and it is not a code problem.
