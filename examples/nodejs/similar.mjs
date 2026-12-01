// Get similar apps with the ScrapeBadger Google Play Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/similar.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/google-play/get-similar

const appId = 'com.duolingo';

const response = await fetch(`https://scrapebadger.com/v1/google-play/apps/${encodeURIComponent(appId)}/similar`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
