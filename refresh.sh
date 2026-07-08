#!/bin/bash
# Refresh litterbox URLs (they expire every 24h) and re-submit to search engines
set -e

echo "$(date): Starting refresh..."

# 1. Re-upload PDFs to litterbox (24h expiry)
cd /root/etsy-prompt-shop

FREEBIE_URL=$(curl -s -F "reqtype=fileupload" -F "time=24h" -F "fileToUpload=@pdfs/freebie-sampler.pdf" https://litterbox.catbox.moe/resources/internals/api.php)
COMPLETE_URL=$(curl -s -F "reqtype=fileupload" -F "time=24h" -F "fileToUpload=@pdfs/COMPLETE-LIBRARY.pdf" https://litterbox.catbox.moe/resources/internals/api.php)

echo "Freebie: $FREEBIE_URL"
echo "Complete: $COMPLETE_URL"

# 2. Update index.html with new URLs
python3 <<PYEOF
content = open('site/index.html').read()
content = content.replace(
    'https://litter.catbox.moe/6qusak.pdf',
    '$FREEBIE_URL'
)
content = content.replace(
    'https://litter.catbox.moe/kjgi3y.pdf',
    '$COMPLETE_URL'
)
open('site/index.html', 'w').write(content)
print("Updated index.html")
PYEOF

# 3. Redeploy to surge
python3 /tmp/surge_redeploy2.py 2>/dev/null || surge /root/etsy-prompt-shop/site etsy-prompt-library.surge.sh 2>/dev/null || true

# 4. Re-submit to IndexNow
for endpoint in "https://api.indexnow.org/IndexNow" "https://www.bing.com/indexnow" "https://yandex.com/indexnow"; do
  curl -s -o /dev/null "${endpoint}?url=https://etsy-prompt-library.surge.sh/&key=etsy-prompt-library-surge-sh" 2>/dev/null
done

echo "$(date): Refresh complete."
