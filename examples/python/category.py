"""Browse a category with the ScrapeBadger Google Play Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/category.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/browse-category
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

category_id = "EDUCATION"

response = requests.get(
    f"https://scrapebadger.com/v1/google-play/categories/{category_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "num": 50,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
