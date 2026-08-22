# Ultimate Conversion Array Mapper (Server GTM)

A high-performance variable template for **Google Tag Manager (Server Container)** that transforms incoming Server Event Data (`items[]`, `currency`) into the exact payload formats required for server-to-server Conversions API tags and HTTP requests.

---

## 13 Supported Platforms & Output Modes

| Platform | Output Mode | Generated Payload / Structure |
| :--- | :--- | :--- |
| **Meta CAPI** | `contents` | `[ { id, quantity, item_price } ]` |
| | `content_ids` / `num_items` / `value` | IDs array, total count, and total order value |
| **Google Analytics 4** | `items` | `[ { item_id, item_name, price, quantity, item_category... } ]` |
| | `item_ids` / `items_name` / `value` | Product IDs, item names, and total value |
| **Google Ads (Remarketing & Conversions)** | `ecomm_prodid` | `[ "101", "202" ]` *(Dynamic Remarketing GMC Product IDs)* |
| | `ecomm_totalvalue` | Total remarketing value as number (`1201.00`) |
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: 'retail' } ]` |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` *(Offline/Enhanced)* |
| | `value` | Total conversion value as number |
| **TikTok Conversions API** | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | Product IDs, total quantity, and total value |
| **Twitter / X Conversions API** | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total item count, and order value |
| **Snapchat Conversions API**| `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | Product ID array, total item count, and total price |
| **Pinterest Conversions API**| `contents` | `[ { id, item_price, quantity, item_name, item_category } ]` |
| | `content_ids` / `num_items` / `value` | Product IDs array, total count, and total value |
| **Microsoft Ads (UET)** | `items` / `ecomm_prodid` | `[ { id, price, name, quantity } ]` and Product IDs array |
| **Klaviyo** | `items` / `item` | Full cart array or single product object |
| | `ItemNames` / `Categories` | Array of names and unique categories for flows |
| | `total_price` | Total monetary value |
| **Reddit Conversions API** | `products` / `content_ids` | `[ { id, name, item_price, quantity, category } ]` and IDs array |
| **Criteo** | `items` / `item` / `item_ids` | Items array, single item, or Product IDs array |
| **OpenAI Ads** | `products` / `amount` | Product array with minor unit amounts and total currency amount |
| **Rakuten** | `items` / `sku_ids` | `[ { sku, product_name, quantity, amount, optional_data.category } ]` |

---

## Installation

1. In Google Tag Manager (Server Container), navigate to **Templates** → **Variable Templates** → **New**.
2. Click the menu icon (**⋮**) in the top-right corner → **Import**.
3. Select `template.tpl` and click **Save**.

---

## Developer

**Md Kalimullah** — Web Analytics Pro  
LinkedIn: [https://www.linkedin.com/in/kalimullahh/](https://www.linkedin.com/in/kalimullahh/)

---

## License

Apache 2.0
