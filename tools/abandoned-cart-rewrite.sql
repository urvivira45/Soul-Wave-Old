-- The three abandoned cart emails, brought to Urvi's 6 November spec.
--
-- A1 no offer. A2 no offer and no coupon paragraph. A3 carries the offer.
-- All three get the standard footer that every other email now uses.
--
-- Safe to run twice: REPLACE finds nothing the second time.

-- 1. The standard footer, on all three.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  '<p style="margin-top:30px;font-size:14px;color:#6B6B6B">Soul Wave, Mumbai. Weave Your Peace.<br>Questions? <a href="https://wa.me/919082079985" style="color:#217E73">Message us on WhatsApp</a>, a real person replies.</p>',
  '<p style="margin-top:30px;font-size:14px;color:#6B6B6B">Questions? Reply to this email or <a href="https://wa.me/919082079985" style="color:#217E73;font-weight:600">WhatsApp us</a>. We reply the same day, Monday to Saturday, 11 AM to 7 PM. Messages that come in late in the evening or outside these hours get a reply the next working day.</p>'
)
WHERE id IN (4,5,6);

-- 2. A1: the footer covers contact now.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  '<p>Have a question before you begin? Just reply to this email.</p>',
  ''
)
WHERE id = 4;

-- 3. A2: the coupon is never shown before a purchase, so this paragraph goes.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  '<p style="background:#FDFBE6;border-radius:14px;padding:16px 18px"><strong>A little bonus:</strong> order today and we send you a welcome coupon afterwards, ₹100 off your next kit. ₹150 with a Combo or Super Combo. Perfect for your second design, or a gift for someone you love.</p>',
  ''
)
WHERE id = 5;

-- 4. A2: the reply promise matches the footer.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  'And whenever you feel stuck, message us on WhatsApp. A real person from our team will reply within 24 to 48 hours, Monday to Saturday. Send us a photo of your piece and we will help you sort it out.',
  'And whenever you feel stuck, message us on WhatsApp. Send us a photo of your piece and a real person from our team will help you sort it out.'
)
WHERE id = 5;

-- 5. A3: the offer, the one place it appears in the abandoned cart series.
UPDATE wp_cartflows_ca_email_templates
SET email_body = REPLACE(
  email_body,
  'Sometimes, you just have to begin.</p>',
  'Sometimes, you just have to begin.</p><p style="background:#FDFBE6;border-radius:14px;padding:16px 18px"><strong>Buy 2 Get 1 Free</strong><br>Add any 3 kits to your bag and one is on us. No code needed. The offer is applied automatically at checkout.</p>'
)
WHERE id = 6;

-- 6. A3: subject carries the offer too.
UPDATE wp_cartflows_ca_email_templates
SET email_subject = 'Is this for me? (Yes, and your third kit can be free)'
WHERE id = 6;
