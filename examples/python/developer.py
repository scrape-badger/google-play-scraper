"""Get a developer's apps with the ScrapeBadger Google Play Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/developer.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-developer
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

developer = "Spotify AB"

response = requests.get(
    f"https://scrapebadger.com/v1/google-play/developers/{developer}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
