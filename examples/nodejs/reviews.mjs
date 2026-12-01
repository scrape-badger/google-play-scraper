// Get app reviews with the ScrapeBadger Google Play Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/reviews.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-reviews

const appId = 'com.duolingo';
const params = new URLSearchParams({
  sort: 'newest',
  count: '20',
});

const response = await fetch(`https://scrapebadger.com/v1/google-play/apps/${encodeURIComponent(appId)}/reviews?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
