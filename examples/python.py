"""France New Companies - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New SAS in Paris this week
run = client.actor("Turboextract/france-new-companies").call(run_input={
    "publishedWithinDays": 7,
    "departments": [
        "75"
    ],
    "companyForms": [
        "SAS",
        "SASU"
    ],
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("city"), item.get("shareCapital"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
