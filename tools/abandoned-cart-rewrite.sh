#!/bin/bash
# Bring the three abandoned cart emails to the 6 November spec.
#
# These live in the Cart Abandonment plugin's database table, not the theme,
# so they cannot be deployed from GitHub. This does the whole rewrite in one
# command: backs the templates up, applies the changes, then checks them.
#
# A1 no offer. A2 no offer and no coupon paragraph. A3 carries the offer and
# says so in its subject. All three get the standard footer.
#
# Safe to run twice: the second run finds nothing to replace.

set -euo pipefail

HOST="soulwave1@45.199.139.29"
WP="cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html && wp"
HERE="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HERE/../abandoned-cart-backup-$(date +%Y-%m-%d-%H%M).sql"

echo "1. Backing the three templates up..."
ssh "$HOST" "$WP db query 'SELECT id, template_name, email_subject, email_body FROM wp_cartflows_ca_email_templates WHERE id IN (4,5,6)'" > "$BACKUP"
echo "   saved to $BACKUP"

echo "2. Applying the rewrite..."
ssh "$HOST" "$WP db query" < "$HERE/abandoned-cart-rewrite.sql"

echo "3. Checking..."
ssh "$HOST" "$WP db query \"
SELECT id,
 email_body LIKE '%Super Combo%'                 AS super_combo_left,
 email_body LIKE '%Soul Wave, Mumbai%'           AS old_footer_left,
 email_body LIKE '%We reply the same day%'       AS has_new_footer,
 email_body LIKE '%Buy 2 Get 1 Free%'            AS mentions_offer
FROM wp_cartflows_ca_email_templates WHERE id IN (4,5,6) ORDER BY id\""

echo
echo "Expected:"
echo "  super_combo_left  0 on all three"
echo "  old_footer_left   0 on all three"
echo "  has_new_footer    1 on all three"
echo "  mentions_offer    0, 0, 1   (only A3, the 72 hour email)"
echo
echo "Then send yourself a test from WooCommerce > Cart Abandonment and read it on a phone."
