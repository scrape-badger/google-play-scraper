#!/usr/bin/env bash
# Get app reviews with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/apps/com.duolingo/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'sort=newest' \
  --data-urlencode 'count=20'
