# Soul Wave: what is left before ads

Updated 16 October 2026. Replaces the 13 October version, which had gone out
of date and had two things wrong in it (it claimed there were no abandoned
cart templates and no webhook; both were wrong, you caught both).

**Where we are: 25 of 32 jobs closed. 7 open.**

Four things came off this list on 16 Oct after checking rather than assuming:
Aggregated Event Measurement (Meta retired the setting), the Razorpay email
setting (checked with Razorpay), the Google Sheet (was broken, now fixed), and
the latest-kits block (built).

---

## Closed

### Sending and deliverability
- [x] Mailboxes on MilesWeb, WP Mail SMTP connected to Brevo
- [x] SPF, DKIM, DMARC at Dynadot, all three verifying
- [x] From-address moved off Gmail to the domain
- [x] mail-tester score 9.3 of 10, which is the practical ceiling
- [x] Reply-To on hello@, BCC on order mail
- [x] Dashes stripped from every outgoing mail, plain text versions fixed
- [x] "Hi ," with no name now reads "Hi there,"

### Tracking
- [x] Meta Pixel plugin removed along with its leftover options
- [x] GA4, Pixel and Clarity each initialise exactly once
- [x] ViewContent, AddToCart, InitiateCheckout, Purchase all firing
- [x] Purchase deduplicated, so a reload cannot double count
- [x] All of it behind the consent gate
- [x] Confirmed Processed in Meta Test Events
- [x] Domain verified in Meta Business Settings
- [x] Search Console verified, sitemap index processed, old www sitemap removed
- [x] llms.txt, robots.txt, sitemap.xml live
- [x] Join popup fires Lead only, never AddToCart or Purchase

### Money and security
- [x] Razorpay keys audited. No secret is exposed anywhere public
- [x] Webhook confirmed genuinely wired, signature verified both ways
- [x] Coupons were switched off store-wide. Fixed. Store credit can now redeem
- [x] Proved credits cannot stack: three ₹100 credits on one kit give ₹100 off
- [x] Debug mode off, Razorpay's own FB and GA analytics off, COD off
- [x] MilesWeb ModSecurity rule unblocked, so Razorpay can reach the site

### The site itself
- [x] Mobile bottom bar: Home, Your bag, Your account
- [x] Navbar fixed, logo centred, Buy now removed where it did not belong
- [x] Account page rebuilt: Orders, Profile, Log out. No cart history
- [x] Profile holds name, email, phone, address, marketing preferences
- [x] Log in by one-time code. No passwords anywhere, 16 Oct
- [x] An unknown email now creates the account, as the page promises, 16 Oct
- [x] Delivery reads 5 to 7 days everywhere on the site
- [x] Support hours corrected in 353 places
- [x] Floating WhatsApp button

### The machinery behind the emails
- [x] Store credit: first order only, ₹100 or ₹150 with a Combo, cap of three
      unspent, expires at 90 days, one-click apply link
- [x] Club welcome email on joining
- [x] Review request 48 hours after an order closes
- [x] Abandoned cart: three templates live at 1 hour, 24 hours, 72 hours.
      From-name is Soul Wave, admin address fixed, 31 test rows cleared
- [x] Member cart capture, 16 Oct. A club member who adds and leaves is now
      recorded, and the welcome email counts as their first touch, so the
      1 hour email is skipped and 24 and 72 follow
- [x] Saturday 16:00 check-in queue, cut off Wednesday
- [x] Google Sheet logging layer. Fixed 16 Oct: rows had never been reaching
      it. The posts were sent without waiting for a reply, which looked free
      and meant they were quietly dropped. Now sent after the page is
      delivered, and failures are recorded instead of vanishing
- [x] Latest-kits block in E5 and E8, 16 Oct: the three kits last updated,
      whatever they are that day. Not new products. The E5 button now also
      applies the credit code instead of asking for it to be typed

---

## Open

### Mine

1. **Install your edited copy** for E1 to E8 and W1 to W9. Waiting on your
   words. Three things to fix when it lands: dashes in the WhatsApp copy,
   support hours, and the abandoned cart timing is 1/24/72 not 24/48.
2. **The latest-kits block** for E5 and E8: the most recently added kits,
   whatever they are that day, with an add-to-cart button on each.
3. **Shadowfax 360 sequence.** Box weights and sizes for all three kits, the
   manual run written as steps, tracking into the Dispatched status.
4. **Plugin updates.** Two are waiting: Cart Abandonment Recovery and
   Elementor. Plus the written procedure: what to back up, what must never
   auto-update.
5. **Read every email word by word.** Sending works; nobody has read what is
   being sent. On a phone, not a laptop. Including the PDF invoice.
6. **Catalogue restructure.** Single kits become their own products. Needs the
   URL map and 301s first or the indexing so far is lost.
7. **SEO and schema re-check**, after the restructure, not before, or it has
   to be done twice. Image filenames too.
8. **Handover**, last, so it describes the site as it ends up. Must include
   how to refund in WooCommerce *and* in Razorpay, since the money left
   through Razorpay and has to go back that way.
9. **Uptime monitoring** before any ad spend.

### Yours

10. **Razorpay**: rotate the key pair once. Eight characters of the secret
    went into a chat transcript on 13 October. The only one left that needs
    your hands.

### Audited 16 Oct, after installing the copy

Checked the machinery rather than my notes, because three days of building
had gone in without a sweep.

Healthy: all four order emails registered, wc-dispatched registered, 65
internal links all returning 200, no PHP fatals, nothing in the error logs,
no password field anywhere on the account page, GA4 and Pixel and Clarity
each initialising exactly once behind the consent gate, ViewContent and
view_item both carrying value and currency.

- [x] **WP-Cron verified working.** DISABLE_WP_CRON is true, so WordPress
      never runs jobs on page loads and something external must call
      wp-cron.php. Proved it does: a one-off probe event was scheduled and
      had been run and cleared when checked. Jobs run 11 to 30 minutes late,
      which is what an external cron on a 15 or 30 minute cycle looks like,
      and harmless for everything we have: abandoned cart at 1h, 24h and 72h,
      E4 at 48 hours, E5 on day 75. Worth re-checking if that external cron
      is ever removed, because every timed email depends on it.
- [x] **Leftover test data cleaned.** One test user and three orphaned 100
      rupee coupons from my own testing on 14 Oct, all locked to
      asha@example.test and unused. Deleted. Back to zero orders, zero
      abandoned rows, one real customer.

Closed from the audit, same day:

- [x] **XML-RPC closed.** Off, no longer advertised in the head or headers,
      and requests refused with a 403 at the door. Verified from outside: the
      POST returns 403 and all four key pages still return 200.
- [x] **Store credit could pay twice.** The first-order check compared order
      dates, which broke when a later order completed before an earlier one.
      It now asks whether that address has already been given a credit.
      Tested three ways, one credit every time.
- [x] **Every check-in WhatsApp link was broken.** The Saturday queue built
      wa.me links with no country code, which WhatsApp rejects. Fixed.
- [x] **Gift recipients.** W4 asked for their number and there was nowhere to
      put it. There is now, and the check-ins follow the gift.

Still open:

- [ ] **Uptime monitoring.** Needs Urvi's own account, 5 minutes.

### Settled on 16 Oct, nothing to do

- **Aggregated Event Measurement.** The page would not load for you because
  Meta removed it. The June 2025 change dropped the need to rank or limit
  events, and the tab went with it. Nothing to configure. Sources conflict on
  whether some accounts still show a panel, and none of them is official Meta
  documentation, so if the tab ever does appear for you, Purchase goes first.
- **Razorpay "Collect email from customers".** You checked this with Razorpay
  directly. Closed.
- **Dataset category** in Meta: part of the same retired flow.

### Decisions still open

- The WhatsApp number is written as plain text in one place, on Contact Us.
  Everywhere else is a wa.me button. Remove it or leave it.
- Magic Checkout says "3-5 business days". The site says 5 to 7. The customer
  sees the checkout one last, so that is the one that matters.
- Payment offers are on in Razorpay. Those are bank offers you do not control.

---

## 14. One real test order, LAST

A test order is only worth anything once the thing being tested has stopped
changing. The store was emptied on 14 Oct, backup at
`pre-order-clear-20261014-1344.sql`, so the first real order is order one.

- [ ] A shipping rate appears on a basket over ₹1,000
- [ ] Magic Checkout returns the customer's email
- [ ] The order records in WooCommerce
- [ ] An account is created
- [ ] The confirmation arrives with the PDF invoice
- [ ] The store credit generates exactly once
- [ ] The webhook fires
- [ ] Pixel Purchase fires once, not twice
- [ ] The order shows on the account page
