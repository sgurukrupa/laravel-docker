#!/bin/bash

# 1. Set default values
PHP_PORT="8000"
VITE_PORT="5173"

# 2. Parse command-line switches
while [[ $# -gt 0 ]]; do
  case "$1" in
    --php-port)
      PHP_PORT="$2"
      shift 2 # Move past both the flag and its value
      ;;
    --php-port=*)
      PHP_PORT="${1#*=}" # Extract everything after '='
      shift
      ;;
    --vite-port)
      VITE_PORT="$2"
      shift 2
      ;;
    --vite-port=*)
      VITE_PORT="${1#*=}"
      shift
      ;;
    -h|--help)
      echo "Usage: $0 [--php-port PORT] [--vite-port PORT]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

# 3. Apply the substitutions
sed -i \
    -e "s/{VITE-PORT}/$VITE_PORT/g" \
    -e "s/{PHP-PORT}/$PHP_PORT/g" /vilt-utils/anyhost.patch

sed -i \
    -E "s|APP_URL=http://localhost:[0-9]+|APP_URL=http://localhost:$PHP_PORT|g" \
    .env
