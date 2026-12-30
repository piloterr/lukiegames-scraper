<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lukiegames-scraper"><img src="images/banner.png" alt="Lukie Games Scraper API by Piloterr – scrape Lukie Games data as JSON" width="100%"></a>
</p>

# Lukie Games Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Lukie Games Scraper API** lets you extract public data from Lukie Games as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Lukie Games Product API** — Get one Lukie Games product from its URL: title, sale and list price in USD, platform, genre, rating and stock, for retro game price tracking.
- **Lukie Games Search API** — Search Lukie Games, a US retro video game store, by keyword and get titles, prices in USD, list prices, platforms, ratings and stock.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Lukie Games Product API](#lukie-games-product-api) | `/v2/lukiegames/product` | 100 | Get one Lukie Games product from its URL |
| [Lukie Games Search API](#lukie-games-search-api) | `/v2/lukiegames/search` | 100 | Search Lukie Games, a US retro video game store, by keyword and get titles, prices in USD, list prices, platforms, ratings and stock. |

## Table of contents

- [How it works](#how-it-works)
- [Lukie Games Product API](#lukie-games-product-api)
- [Lukie Games Search API](#lukie-games-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Lukie Games Product API

Get one Lukie Games product from its URL: title, sale and list price in USD, platform, genre, rating and stock, for retro game price tracking.

`GET | POST https://api.piloterr.com/v2/lukiegames/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a product page on lukiegames.com, such as a url value returned by Lukie Games Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lukiegames/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LukieGamesProduct = {
  id?: string;
  sku?: string;
  url?: string;
  msrp?: number;
  brand?: string;
  genre?: string;
  image?: string;
  price?: number;
  title?: string;
  rating?: number;
  on_sale?: boolean;
  currency?: string;
  in_stock?: boolean;
  platform?: string;
  msrp_display?: string;
  price_display?: string;
  ratings_count?: number;
};

const params = new URLSearchParams({
  "query": "https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html",
});

const response = await fetch(`https://api.piloterr.com/v2/lukiegames/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LukieGamesProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lukiegames/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "GC_ZELDA_TWILIGHT_PRINCESS",
  "sku": "GC_ZELDA_TWILIGHT_PRINCESS",
  "url": "https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html",
  "msrp": 309.99,
  "brand": "Nintendo",
  "genre": "Action & Adventure",
  "image": "https://www.lukiegames.com/thumbnail.asp?file=assets/images/GC/gc_zelda_twilight_princess_p_7cxg6h.jpg&maxx=300&maxy=0",
  "price": 268.97,
  "title": "Zelda Twilight Princess",
  "rating": 5,
  "on_sale": true,
  "currency": "USD",
  "in_stock": true,
  "platform": "Nintendo Gamecube",
  "msrp_display": "$309.99",
  "price_display": "$268.97",
  "ratings_count": 18
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Product identifier, the SKU. |
| `sku` | string | Store stock keeping unit. |
| `url` | string | URL of the product page. |
| `msrp` | number | List price, null when equal to the price. |
| `brand` | string | Brand, or null. |
| `genre` | string | Game genre, or null. |
| `image` | string | URL of the cover or product image. |
| `price` | number | Current price. |
| `title` | string | Product name. |
| `rating` | integer | Average customer rating, or null. |
| `on_sale` | boolean | Whether the store marks the product as on sale. |
| `currency` | string | Currency code, USD. |
| `in_stock` | boolean | Whether the product is in stock. |
| `platform` | string | Console the product is made for, or null. |
| `msrp_display` | string | List price with the dollar sign. |
| `price_display` | string | Current price with the dollar sign. |
| `ratings_count` | integer | Number of ratings, or null. |

## Lukie Games Search API

Search Lukie Games, a US retro video game store, by keyword and get titles, prices in USD, list prices, platforms, ratings and stock.

`GET | POST https://api.piloterr.com/v2/lukiegames/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A game or series name, or a Lukie Games search URL with its q value and, optionally, page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lukiegames/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "zelda",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LukieGamesSearch = {
  results?: {
    id?: string;
    sku?: string;
    url?: string;
    msrp?: number;
    brand?: string;
    genre?: string;
    image?: string;
    price?: number;
    title?: string;
    rating?: number;
    on_sale?: boolean;
    currency?: string;
    in_stock?: boolean;
    platform?: string;
    msrp_display?: string;
    price_display?: string;
    ratings_count?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "zelda",
});

const response = await fetch(`https://api.piloterr.com/v2/lukiegames/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LukieGamesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lukiegames/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "zelda"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "GC_ZELDA_TWILIGHT_PRINCESS",
      "sku": "GC_ZELDA_TWILIGHT_PRINCESS",
      "url": "https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html",
      "msrp": 309.99,
      "brand": "Nintendo",
      "genre": "Action & Adventure",
      "image": "https://www.lukiegames.com/thumbnail.asp?file=assets/images/GC/gc_zelda_twilight_princess_p_7cxg6h.jpg&maxx=300&maxy=0",
      "price": 268.97,
      "title": "Zelda Twilight Princess",
      "rating": 5,
      "on_sale": true,
      "currency": "USD",
      "in_stock": true,
      "platform": "Nintendo Gamecube",
      "msrp_display": "$309.99",
      "price_display": "$268.97",
      "ratings_count": 18
    },
    {
      "id": "NES_ZELDA_GOLD",
      "sku": "NES_ZELDA_GOLD",
      "url": "https://www.lukiegames.com/Zelda-Legend-of-NES-Nintendo-Game.html",
      "msrp": 69.99,
      "brand": "Nintendo",
      "genre": "Action & Adventure",
      "image": "https://www.lukiegames.com/thumbnail.asp?file=assets/images/NES/Cartscans/zeldacart.jpg&maxx=300&maxy=0",
      "price": 51.97,
      "title": "The Legend of Zelda",
      "rating": 5,
      "on_sale": true,
      "currency": "USD",
      "in_stock": true,
      "platform": "Nintendo NES",
      "msrp_display": "$69.99",
      "price_display": "$51.97",
      "ratings_count": 95
    }
  ],
  "pagination": {
    "next": "https://www.lukiegames.com/search.asp?q=zelda&page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 6,
    "total_results": 121
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Product cards: id, sku, title, url, price, price_display, msrp, msrp_display, currency, image, brand, platform, genre, rating, ratings_count, in_stock and on_sa |
| `results[].id` | string |  |
| `results[].sku` | string |  |
| `results[].url` | string |  |
| `results[].msrp` | number |  |
| `results[].brand` | string |  |
| `results[].genre` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].rating` | integer |  |
| `results[].on_sale` | boolean |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].platform` | string |  |
| `results[].msrp_display` | string |  |
| `results[].price_display` | string |  |
| `results[].ratings_count` | integer |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Lukie Games plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Lukie Games?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/lukiegames/product` **100**, `/v2/lukiegames/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper) for plans.

### What data does the Lukie Games API return?

Each endpoint returns structured JSON: **Lukie Games Product** — `id`, `sku`, `url`, `msrp`, `brand`, `genre`; **Lukie Games Search** — `results[]`, `results[].id`, `results[].sku`, `results[].url`, `results[].msrp`, `results[].brand`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lukiegames-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lukiegames-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lukiegames-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Lukie Games is a trademark of its respective owner. This repository is not affiliated with or endorsed by Lukie Games. Examples are released under the MIT license.</sub>
