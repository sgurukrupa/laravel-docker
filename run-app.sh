#!/bin/bash

cd /workbench
[[ -f vite.config.ts.bak ]] && cp -f vite.config.ts.bak vite.config.ts
[[ -f composer.json.bak ]] && cp -f composer.json.bak composer.json
source substitute-port.sh "$@"
patch -p1 -b -z .bak < /vilt-utils/anyhost.patch
jq '.scripts["dev-docker"] = [
  "Composer\\Config::disableProcessTimeout",
  "@php artisan serve --host 0.0.0.0 --port 8000 &",
  "npm run dev"
]' composer.json > composer.json.tmp && mv composer.json.tmp composer.json
composer run dev-docker
