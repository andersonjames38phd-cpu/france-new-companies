// France New Companies - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New software companies
const run = await client.actor('Turboextract/france-new-companies').call({
    "publishedWithinDays": 14,
    "keywords": [
        "logiciel"
    ]
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.city, item.shareCapital);
}
