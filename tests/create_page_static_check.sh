#!/usr/bin/env bash
set -euo pipefail

APP_VIEW="src/documents/scripts/views/app.js.coffee"
INDEX_VIEW="src/documents/index.html.coffee"

grep -Fq "'click .button-add-document': 'clickAddDocument'" "$APP_VIEW"
grep -Fq "clickAddDocument: (e) =>" "$APP_VIEW"
grep -Fq "files.create" "$APP_VIEW"
grep -Fq "button-add-document" "$INDEX_VIEW"

echo "create page static checks passed"
