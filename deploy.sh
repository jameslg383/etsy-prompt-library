#!/bin/bash
# One-command deploy script for the Etsy Seller AI Prompt Library
# Usage: ./deploy.sh
#
# This script will:
# 1. Install surge.sh CLI (if needed)
# 2. Generate all PDFs from markdown source
# 3. Upload all PDFs to litterbox.catbox.moe (free, anonymous, 24h)
# 4. Deploy the site to surge.sh (free subdomain)
#
# Requirements: pandoc, node, npm

set -e

echo "=================================================="
echo "  Etsy Seller AI Prompt Library - Deploy Script"
echo "=================================================="
echo ""

# Step 1: Check for pandoc
if ! command -v pandoc &> /dev/null; then
  echo "Installing pandoc..."
  sudo apt-get update -qq && sudo apt-get install -y pandoc
fi

# Step 2: Check for surge
if ! command -v surge &> /dev/null; then
  echo "Installing surge CLI..."
  npm install -g surge
fi

# Step 3: Set defaults (edit these)
DOMAIN="${SURGE_DOMAIN:-etsy-prompt-library.surge.sh}"
EMAIL="${SURGE_EMAIL:-promptlibrary@sharklasers.com}"
PASSWORD="${SURGE_PASSWORD:-PromptLib2026!Surge}"

echo "Deploying to: $DOMAIN"
echo ""

# Step 4: Generate PDFs
echo "[1/4] Generating PDFs from markdown..."
mkdir -p pdfs
for md in pack-*.md; do
  base=$(basename "$md" .md)
  pandoc "$md" -o "pdfs/${base}.pdf" --pdf-engine=xelatex -V geometry:margin=0.9in -V mainfont="DejaVu Sans" -V fontsize=10pt 2>/dev/null
  echo "  -> pdfs/${base}.pdf"
done

pandoc COMPLETE-LIBRARY.md -o pdfs/COMPLETE-LIBRARY.pdf --pdf-engine=xelatex -V geometry:margin=0.8in -V mainfont="DejaVu Sans" -V fontsize=9pt 2>/dev/null
echo "  -> pdfs/COMPLETE-LIBRARY.pdf"

pandoc site/freebie-sampler.md -o pdfs/freebie-sampler.pdf --pdf-engine=xelatex -V geometry:margin=0.9in -V mainfont="DejaVu Sans" -V fontsize=10pt 2>/dev/null
echo "  -> pdfs/freebie-sampler.pdf"

# Step 5: Upload PDFs to litterbox (24h free hosting)
echo ""
echo "[2/4] Uploading PDFs to litterbox.catbox.moe (24h free)..."
LITTER_FREE=$(curl -s -F "reqtype=fileupload" -F "time=24h" -F "fileToUpload=@pdfs/freebie-sampler.pdf" https://litterbox.catbox.moe/resources/internals/api.php)
echo "  freebie-sampler.pdf -> $LITTER_FREE"

LITTER_COMPLETE=$(curl -s -F "reqtype=fileupload" -F "time=24h" -F "fileToUpload=@pdfs/COMPLETE-LIBRARY.pdf" https://litterbox.catbox.moe/resources/internals/api.php)
echo "  COMPLETE-LIBRARY.pdf -> $LITTER_COMPLETE"

# Upload each pack
declare -A LITTER_URLS
for pdf in pdfs/pack-*.pdf; do
  base=$(basename "$pdf" .pdf)
  url=$(curl -s -F "reqtype=fileupload" -F "time=24h" -F "fileToUpload=@$pdf" https://litterbox.catbox.moe/resources/internals/api.php)
  LITTER_URLS[$base]=$url
  echo "  $base -> $url"
done

# Step 6: Update index.html with new litterbox URLs
echo ""
echo "[3/4] Updating site with current PDF URLs..."

# We use a Python one-liner for safe replacement
python3 <<EOF
import re
content = open('site/index.html').read()
mapping = {
    'freebie-sampler.pdf': '$LITTER_FREE',
    'COMPLETE-LIBRARY.pdf': '$LITTER_COMPLETE',
    'pack-01-printables.pdf': '${LITTER_URLS[pack-01-printables]}',
    'pack-02-svgs.pdf': '${LITTER_URLS[pack-02-svgs]}',
    'pack-03-tshirts.pdf': '${LITTER_URLS[pack-03-tshirts]}',
    'pack-04-digital-art.pdf': '${LITTER_URLS[pack-04-digital-art]}',
    'pack-05-social-media.pdf': '${LITTER_URLS[pack-05-social-media]}',
    'pack-06-etsy-seo.pdf': '${LITTER_URLS[pack-06-etsy-seo]}',
    'pack-07-email-marketing.pdf': '${LITTER_URLS[pack-07-email-marketing]}',
    'pack-08-pinterest.pdf': '${LITTER_URLS[pack-08-pinterest]}',
    'pack-09-customer-service.pdf': '${LITTER_URLS[pack-09-customer-service]}',
    'pack-10-pricing-branding-photo.pdf': '${LITTER_URLS[pack-10-pricing-branding-photo]}',
}
for fname, url in mapping.items():
    content = content.replace(f'https://litter.catbox.moe/{fname.split(".")[0]}.pdf', url)
open('site/index.html', 'w').write(content)
print("  -> Updated site/index.html with current URLs")
EOF

# Step 7: Deploy to surge
echo ""
echo "[4/4] Deploying to $DOMAIN..."
# Use surge with credentials via netrc
cat > ~/.netrc <<NETRC
machine surge.surge.sh
  login $EMAIL
  password $PASSWORD
NETRC
chmod 600 ~/.netrc

# Surge requires first-time setup with a domain
cd site
surge . "$DOMAIN" < /dev/null || surge . "$DOMAIN" || true
cd ..

echo ""
echo "=================================================="
echo "  DEPLOY COMPLETE"
echo "=================================================="
echo ""
echo "Site URL:    https://$DOMAIN/"
echo "Freebie URL: $LITTER_FREE"
echo "Complete:    $LITTER_COMPLETE"
echo ""
echo "Note: litterbox.catbox.moe URLs expire in 24 hours."
echo "Re-run this script to refresh the URLs."
echo ""
echo "Marketing: see MARKETING-ASSETS.md for ready-to-post content"
echo "Refund support: promptlibrary@sharklasers.com (sharklasers inbox)"
echo "=================================================="
