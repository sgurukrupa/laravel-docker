#!/bin/bash

cd /workbench
[[ -f vite.config.ts.bak ]] && cp -f vite.config.ts.bak vite.config.ts
[[ -f composer.json.bak ]] && cp -f composer.json.bak composer.json
source substitute-port.sh "$@"
patch -p1 -b -z .bak < /vilt-utils/anyhost.patch
composer run dev-docker
