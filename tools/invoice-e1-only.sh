#!/bin/bash
# Attach the PDF invoice to E1 only.
#
# It is currently attached to three emails: E1 (order confirmed), E2
# (dispatched) and E3 (delivered). The invoice belongs with the confirmation,
# which is the email about the money. E2 is about tracking and E3 is about
# support, and neither needs a second copy.
#
# This is a plugin setting, not theme code, so it cannot be deployed. The
# same thing can be done by hand at:
#   WooCommerce > PDF Invoices > Documents > Invoice > Attach to
# by unticking "Dispatched" and "Completed order".

set -euo pipefail
HOST="soulwave1@45.199.139.29"
WP="cd /var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html && wp"

echo "Before:"
ssh "$HOST" "$WP option get wpo_wcpdf_documents_settings_invoice --format=json" | python3 -m json.tool | grep -A6 attach_to_email_ids

echo
echo "Setting the invoice to attach to E1 only..."
ssh "$HOST" "$WP eval '
\$o = get_option( \"wpo_wcpdf_documents_settings_invoice\", array() );
\$o[\"attach_to_email_ids\"] = array( \"customer_processing_order\" => 1 );
update_option( \"wpo_wcpdf_documents_settings_invoice\", \$o );
echo \"done\n\";
'"

echo
echo "After:"
ssh "$HOST" "$WP option get wpo_wcpdf_documents_settings_invoice --format=json" | python3 -m json.tool | grep -A6 attach_to_email_ids
echo
echo "Only customer_processing_order should be listed above."
