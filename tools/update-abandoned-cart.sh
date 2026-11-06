#!/bin/bash
# Update the three abandoned cart emails on the live site.
#
# These live in the Cart Abandonment plugin's own database table, not in the
# theme, so they cannot be deployed from GitHub. This does in one command what
# would otherwise be three lots of pasting HTML into a plugin screen.
#
# It backs the three templates up to this folder first, applies the changes,
# then checks the result. Safe to run twice: the second run finds nothing to
# replace and changes nothing.

set -euo pipefail

HOST="soulwave1@45.199.139.29"
WP="cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html && wp"
HERE="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y-%m-%d-%H%M)"
BACKUP="$HERE/../backups-abandoned-cart-$STAMP.sql"

echo "1. Backing the three templates up..."
mkdir -p "$(dirname "$BACKUP")"
ssh "$HOST" "$WP db query 'SELECT id, template_name, email_subject, email_body FROM wp_cartflows_ca_email_templates WHERE id IN (4,5,6)'" > "$BACKUP"
echo "   saved to $BACKUP"

echo "2. Applying the changes..."
ssh "$HOST" "$WP db query" < "$HERE/abandoned-cart-update.sql"

echo "3. Checking the result..."
ssh "$HOST" "$WP db query \"
SELECT id,
  email_body LIKE '%Super Combo%'        AS still_says_super_combo,
  email_body LIKE '%buy 2 kits%'
    OR email_body LIKE '%Buy 2 kits%'    AS mentions_the_offer,
  email_body LIKE '%₹100 off your next kit%' AS still_says_100
FROM wp_cartflows_ca_email_templates WHERE id IN (4,5,6) ORDER BY id\""

echo
echo "still_says_super_combo and still_says_100 should both be 0 on every row."
echo "mentions_the_offer should be 1 on every row."
echo
echo "Then send yourself a test from WooCommerce > Cart Abandonment and read it on a phone."
