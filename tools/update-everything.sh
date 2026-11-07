#!/bin/bash
# Put everything live, in one go.
#
# Three things have to happen because the site keeps them in three places:
#
#   1. THEME FILES. Every email and WhatsApp message written in code, the
#      complaint hold, the stock screen. A deploy copies files, so this is
#      the only part a deploy can reach.
#
#   2. THE PLUGIN'S DATABASE TABLE. The three abandoned cart emails are rows
#      in wp_cartflows_ca_email_templates, put there by the Cart Abandonment
#      plugin. They are not in the theme, so no deploy will ever touch them.
#
#   3. A WORDPRESS OPTION. Which emails the PDF invoice attaches to is a
#      setting, not a file.
#
# This runs all three in order and stops at the first failure.

set -euo pipefail

THEME="$HOME/Local Sites/soulwave/app/public/wp-content/themes/soulwave-child"
HERE="$(cd "$(dirname "$0")" && pwd)"

echo "############################################################"
echo "# 1 of 3: the theme, every email and message in code"
echo "############################################################"
( cd "$THEME" && ./tools/deploy.sh --go )

echo
echo "############################################################"
echo "# 2 of 3: the three abandoned cart emails, in the plugin"
echo "############################################################"
"$HERE/abandoned-cart-rewrite.sh"

echo
echo "############################################################"
echo "# 3 of 3: the invoice, on the order confirmation only"
echo "############################################################"
"$HERE/invoice-e1-only.sh"

echo
echo "############################################################"
echo "# Done. Two things are left, and neither can be scripted:"
echo "#"
echo "#   Settings > General > Google review link"
echo "#     https://g.page/r/CexulylLOwJDEBM/review"
echo "#"
echo "#   LiteSpeed Cache > Toolbox > Purge All"
echo "############################################################"
