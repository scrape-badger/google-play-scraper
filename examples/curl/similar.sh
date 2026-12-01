#!/usr/bin/env bash
# Get similar apps with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/similar.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-similar

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/apps/com.duolingo/similar" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
