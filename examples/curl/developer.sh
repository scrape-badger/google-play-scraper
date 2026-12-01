#!/usr/bin/env bash
# Get a developer's apps with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/developer.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-developer

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/developers/Spotify%20AB" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
