#!/usr/bin/env bash
# List storefronts and languages with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/list-markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
