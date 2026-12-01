#!/usr/bin/env bash
# Get app permissions with the ScrapeBadger Google Play Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/permissions.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-permissions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google-play/apps/com.spotify.music/permissions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
