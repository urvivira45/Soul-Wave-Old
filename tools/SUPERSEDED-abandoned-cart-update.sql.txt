-- Soul Wave: bring the three abandoned cart emails up to date.
--
-- 1. Removes Super Combo, which was deleted from the catalogue on 16 October.
-- 2. Makes the coupon a flat Rs 150, matching the change on 6 November.
-- 3. Mentions Buy 2 Get 1 Free in all three.
--
-- Safe to run twice: REPLACE finds nothing the second time and changes nothing.

-- Template 5, the 24 hour email. Replaces the stale bonus paragraph.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  '<strong>A little bonus:</strong> order today and we send you a welcome coupon afterwards, ₹100 off your next kit. ₹150 with a Combo or Super Combo. Perfect for your second design, or a gift for someone you love.',
  '<strong>Buy 2 kits, get 1 free:</strong> add any 3 kits and the lowest priced one comes off your total, automatically. No code needed.<br><br>And after your order we send you a welcome coupon, ₹150 off your next kit. Perfect for your second design, or a gift for someone you love.'
)
WHERE id = 5;

-- Template 4, the 1 hour email. Adds the offer after the reassurance paragraph.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  'and shipping is free across India.</p>',
  'and shipping is free across India.</p><p style="background:#FDFBE6;border-radius:14px;padding:16px 18px"><strong>One more thing while it lasts:</strong> buy 2 kits and get 1 free. Add any 3 kits and the lowest priced one comes off your total, automatically. No code needed.</p>'
)
WHERE id = 4;

-- Template 6, the 72 hour email. Adds the offer before the button.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  'Sometimes, you just have to begin.</p>',
  'Sometimes, you just have to begin.</p><p style="background:#FDFBE6;border-radius:14px;padding:16px 18px"><strong>Thinking of a second design, or one as a gift?</strong> Buy 2 kits and get 1 free. The lowest priced of any 3 kits comes off your total, automatically.</p>'
)
WHERE id = 6;
