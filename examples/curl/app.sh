#!/usr/bin/env bash
# Get app details with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/app.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-app

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/apps/com.spotify.music" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=US' \
  --data-urlencode 'lang=en'
