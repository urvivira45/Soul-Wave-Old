# Abandoned cart emails: the three edits to paste

**Where:** WordPress admin → **WooCommerce → Cart Abandonment → Templates**.
These three emails live in the plugin's own database table, not in the theme,
so they cannot be deployed from GitHub. They are edited by hand, here.

**Important caveat before you start.** The plugin has no idea whether Buy 2
Get 1 Free is running. In the theme, every mention of the offer switches
itself off with the offer. **These three cannot.** So when the offer ends,
come back to this screen and take these lines out, or the emails will promise
an offer that no longer exists. That is exactly what happened with Super
Combo: it was typed into email 2 on an earlier date, the product was deleted
on 16 October, and the email carried on offering it for three weeks.

---

## 1. "Soul Wave 2: you will not be doing this alone" (24 hours)

**This is the urgent one.** It is the email with the Super Combo text, and it
has already gone out.

**Find this paragraph:**

> A little bonus: order today and we send you a welcome coupon afterwards,
> ₹100 off your next kit. ₹150 with a Combo or Super Combo. Perfect for your
> second design, or a gift for someone you love.

**Replace it with:**

> Buy 2 kits, get 1 free: add any 3 kits and the lowest priced one comes off
> your total, automatically. No code needed.
>
> And after your order we send you a welcome coupon, ₹150 off your next kit.
> Perfect for your second design, or a gift for someone you love.

Three things changed. Super Combo is gone, the offer is mentioned, and the
coupon is now a flat ₹150 for everybody rather than "₹100, or ₹150 with a
Combo". The coupon stays in this email because it is earned *after* the
order, so it does not clash with the offer at checkout.

**This is the only place the amount is typed.** Everywhere else the emails
print the real figure, so if the amount ever changes again, this paragraph is
the one to come back to.

---

## 2. "Soul Wave 1: your evening could look different" (1 hour)

**Find:**

> No supplies to hunt for, no skills needed. Your design is printed and
> ready, every kit is checked before it ships, and shipping is free across
> India.

**Add a new paragraph straight after it:**

> One more thing while it lasts: buy 2 kits and get 1 free. Add any 3 kits
> and the lowest priced one comes off your total, automatically. No code
> needed.

---

## 3. "Soul Wave 3: is this for me" (72 hours)

**Find:**

> You do not have to wait until you feel creative, confident, or ready.
> Sometimes, you just have to begin.

**Add a new paragraph straight after it:**

> If you are thinking of a second design, or one as a gift: buy 2 kits and
> get 1 free. The lowest priced of any 3 kits comes off your total,
> automatically.

---

## After pasting

1. Save each template.
2. Send yourself a test from the plugin's preview if it offers one, and read
   it on a phone.
3. Check there are no em dashes or en dashes. Ranges are written "5 to 7".

## One judgement call worth making

Buy 2 Get 1 Free pushes people towards three-kit baskets, and **Butterfly
Bloom is down to 10 printed panels**. Three-kit orders will take that to zero
quickly, and when it hits zero the design disappears from the site and from
the Combo picker on its own. Either print more panels before pushing the offer
hard, or accept that Butterfly Bloom may sell out first.
