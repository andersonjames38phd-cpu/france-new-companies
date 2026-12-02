#!/usr/bin/env bash
# France New Companies - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~france-new-companies"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New SAS in Paris this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 7,
    "departments": [
      "75"
    ],
    "companyForms": [
      "SAS",
      "SASU"
    ],
    "maxResults": 500
  }'

# 2. New software companies (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 14,
    "keywords": [
      "logiciel"
    ]
  }'

# 3. Every new company from the last 2 days (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 2,
    "maxResults": 5000
  }'
