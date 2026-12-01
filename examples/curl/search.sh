#!/usr/bin/env bash
# Search apps with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=meditation' \
  --data-urlencode 'country=US' \
  --data-urlencode 'lang=en'
