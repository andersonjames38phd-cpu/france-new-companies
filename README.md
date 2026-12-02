# France New Companies: Fresh Leads from BODACC

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/france-new-companies)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20company-brightgreen)](#pricing)

**Export newly registered French companies from the official BODACC gazette (Bulletin officiel des annonces civiles et commerciales), with SIREN, company name, legal form, share capital, activity, registered office address, postcode, city, department, region, commercial court, registration, start and publication dates.** Filter by department, city, legal form, keyword or capital. Fresh B2B leads in France, every day. No API key.

BODACC published 18,996 new French company registrations in November. 7,873 were SAS or SASU, 6,677 were property companies (SCI), and 2,242 are based in Paris.

**Try it now →** [apify.com/Turboextract/france-new-companies](https://apify.com/Turboextract/france-new-companies)

---

## Why this exists

- BODACC shows notices one by one in a search page.
- Company data is buried in long legal notices.
- Sole traders and companies are mixed together.
- Sales teams need new French companies in one sheet.

---

## Who this is for

- **Accountants and lawyers** offering services to new companies
- **Banks, fintechs and insurers** reaching businesses in their first weeks
- **B2B sales teams** building fresh lead lists in France
- **Office, software and telecom providers** looking for new customers
- **Analysts** tracking new business formation by region and sector

---

## What you get

```json
{
  "siren": "133059808",
  "name": "AERATECH SERVICES",
  "legalForm": "SAS",
  "legalFormName": "Société par Actions Simplifiée",
  "legalFormEnglish": "simplified joint stock company",
  "shareCapital": 2000,
  "currency": "EUR",
  "activity": "Nettoyage, entretien et dégraissage des systèmes de ventilation, hottes professionnelles, conduits d'extraction et VMC.",
  "activityStartDate": "2026-12-01",
  "publishedDate": "2026-12-02",
  "address": "286 Rue Des Grandes Raies",
  "postcode": "01320",
  "city": "Chalamont",
  "department": "Ain",
  "region": "Auvergne-Rhône-Alpes",
  "court": "Greffe du Tribunal de Commerce de Bourg-en-Bresse",
  "url": "https://www.bodacc.fr/pages/annonces-commerciales-detail/?q.id=id:A2026023192",
  "annuaireUrl": "https://annuaire-entreprises.data.gouv.fr/entreprise/133059808"
}
```

The sample is shortened. Rows also include the trade name, registration date, address detail, department code and registry.

---

## How it works

```mermaid
flowchart LR
    A[Days back and filters] --> B[BODACC open data API]
    B --> C[Creation notices by day]
    C --> D[Companies only, no sole traders]
    D --> E[Rows, newest first]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Published within days**, like 7.
3. Optional: pick **Departments**, like `75`, **Legal forms**, like `SAS`, or **Keywords**, like `restaurant`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~france-new-companies/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"publishedWithinDays": 14, "departments": ["75", "92"], "companyForms": ["SAS", "SASU"]}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/france-new-companies").call(run_input={"publishedWithinDays": 7, "keywords": ["logiciel"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["city"], row["shareCapital"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `publishedWithinDays` | 7 | Days of BODACC notices to read, newest first |
| `departments` | – | Department numbers or names, like 75 or Gironde |
| `cities` | – | Cities of the registered office |
| `companyForms` | SAS, SASU | SAS, SASU, SARL, EURL, SA, SCI, SNC and more |
| `keywords` | – | Words in the name or activity |
| `minCapital` | 0 | Skip companies with a smaller share capital |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per company delivered.** 1,000 new companies cost $2.

| Option | 1,000 companies |
|---|---|
| **France New Companies** | **$2** |
| French lead list vendors | $100+ |
| Reading BODACC by hand | days |

---

## Common use cases

- **Accounting leads**: new SAS and SARL in your department every week
- **Banking and insurance**: businesses that still need an account or a policy
- **Sector leads**: new restaurants, software firms or builders by keyword
- **European expansion**: pair with Estonia, Latvia and Finland for a wider lead feed
- **Market research**: new business formation by region and legal form

---

## Tips for best results

- Run it daily with a scheduler and **Published within days** set to 2 for a steady lead feed.
- Leave out `SCI` in **Legal forms** if you only want operating businesses, since SCIs usually hold property.
- Use **Min share capital** to focus on better funded companies.

---

## Pairs well with

- [Estonia New Companies](https://apify.com/Turboextract/estonia-new-companies): new Estonian companies from Äriregister
- [Latvia New Companies](https://apify.com/Turboextract/latvia-new-companies): new Latvian companies from the Enterprise Register
- [UK New Companies](https://apify.com/Turboextract/uk-new-companies): new UK companies from Companies House

---

## FAQ

**Do I need a key?** No. The actor reads the free BODACC open data API run by DILA, the French official publications office.

**Does it include sole traders?** No. Notices for individual entrepreneurs name private people, so they are left out.

**Does it include directors' names, emails or phone numbers?** No. Rows include company data only.

**How fresh is the data?** BODACC publishes new notices most working days, usually a few days after registration.

**Is it legal?** Yes. BODACC is an official public gazette, published as open data under the Licence Ouverte.

---

## SEO keywords

France new companies, BODACC scraper, nouvelles entreprises France, French company register leads, BODACC API export, new SAS companies list, France B2B leads, French business registrations

---

## Support

- Actor page: https://apify.com/Turboextract/france-new-companies
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
