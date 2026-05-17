#!/usr/bin/env bash
# Toolkit 05 — curl essentials.
# -I        HEAD request: response headers only
# -L        follow redirects
# -s        silent (no progress bar) — pair with --show-error to keep errors
# -o FILE   write body to FILE instead of stdout
# --fail    exit non-zero on HTTP 4xx/5xx (great for scripts)
set -u

URL=https://example.com

echo "--- response headers only ---"
curl -sI "$URL"

echo ""
echo "--- follow redirects + show final URL ---"
curl -sIL -o /dev/null -w '%{http_code}  %{url_effective}\n' "$URL"

echo ""
echo "--- download to file, fail loudly on error ---"
curl --fail -sSL "$URL" -o /tmp/example.html
ls -lh /tmp/example.html
head -3 /tmp/example.html

echo ""
echo "--- POST JSON, custom header ---"
echo 'curl -sS -X POST https://httpbin.org/post \\'
echo '     -H "Content-Type: application/json" \\'
echo "     -d '{\"hello\":\"world\"}'"
