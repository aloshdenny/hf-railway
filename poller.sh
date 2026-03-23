#!/bin/bash
IFS=',' read -ra URLS <<< "$URLS"

while true; do
  for url in "${URLS[@]}"; do
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $url"
    curl -I "$url" --silent --output /dev/null -w "  → %{http_code} | %{time_total}s\n"
    sleep 1
  done
done
