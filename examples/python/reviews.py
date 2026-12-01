"""Get app reviews with the ScrapeBadger Google Play Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/reviews.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-reviews
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

app_id = "com.duolingo"

response = requests.get(
    f"https://scrapebadger.com/v1/google-play/apps/{app_id}/reviews",
    headers={"X-API-Key": API_KEY},
    params={
        "sort": "newest",
        "count": 20,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
