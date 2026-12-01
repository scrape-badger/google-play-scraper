// Get a developer's apps with the ScrapeBadger Google Play Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/developer.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-developer

const developer = 'Spotify AB';

const response = await fetch(`https://scrapebadger.com/v1/google-play/developers/${encodeURIComponent(developer)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
