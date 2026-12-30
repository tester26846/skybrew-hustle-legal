#!/usr/bin/env bash
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "Usage: ./set-email.sh your-support@email.com"
  exit 1
fi
NEW_EMAIL="$1"
for f in index.html privacy.html terms.html support.html; do
  sed -i "s/SUPPORT_EMAIL_TBD/$NEW_EMAIL/g" "$f"
done
echo "Updated contact email to $NEW_EMAIL in all HTML files."
