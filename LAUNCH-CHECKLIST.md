# Soul Wave: what is left before ads

Updated 16 October 2026. Replaces the 13 October version, which had gone out
of date and had two things wrong in it (it claimed there were no abandoned
cart templates and no webhook; both were wrong, you caught both).

**Where we are: 21 of 34 jobs closed. 13 open, and 4 of those are yours, not
mine.**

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
- [x] Google Sheet logging layer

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

10. **Meta**: set the Aggregated Event Measurement priority order, and set the
    dataset category, which is still None.
11. **Razorpay**: rotate the key pair once. Eight characters of the secret
    went into a chat transcript on 13 October.
12. **Razorpay**: confirm "Collect email from customers" is ON. It was off,
    and without it Magic Checkout returns no email, which breaks the
    abandoned cart for everyone who is not a club member.
13. **Confirm the Google Sheet** received the two test rows.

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
