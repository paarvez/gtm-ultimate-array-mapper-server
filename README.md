# Ultimate Conversion Array Mapper (Server)

Server-Side GTM variable template that transforms incoming Server Event Data (`items[]`) into platform-compliant payload objects for 13 server-to-server Conversions APIs.

---

## Features

* **Event Data Auto-Extraction:** Reads `items` and all 5 category levels directly from Server Event Data (`getEventData('items')`).
* **Type Sanitization:** Parses dirty string prices (`"$700.00"` → `700`), quantities (`"2"` → `2`), and IDs (`28` → `"28"`).
* **Minor Currency Units:** Converts zero-decimal (JPY, KRW), three-decimal (KWD, BHD), and standard currencies into minor integer units for OpenAI Ads.
* **Full Web Container Parity:** Exact same platform outputs and custom parameter support as the Web template.

---

## Output Formats by Platform

| Platform | Output Mode | Generated Structure |
| :--- | :--- | :--- |
| **Meta CAPI** | `contents` | `[ { id, quantity, item_price } ]` |
| | `content_ids` / `num_items` / `value` | IDs array, total count, and total order value |
| **Google Ads** | `ecomm_prodid` | `[ "101", "202" ]` (GMC Product IDs) |
| | `ecomm_totalvalue` | Total value number (`700.00`) |
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: "retail" } ]` |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` |
| | `value` | Total conversion value |
| **GA4** | `items` | `[ { item_id, item_name, price, quantity, item_category } ]` |
| | `item_ids` / `items_name` / `value` | Array of IDs, names, or total value |
| **TikTok CAPI** | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | Array of IDs, total count, or total value |
| **Twitter / X CAPI** | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total count, or total value |
| **Snapchat CAPI** | `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | Array of IDs, total count, or total price |
| **Pinterest CAPI** | `contents` / `line_items` | `[ { id, item_price, quantity, item_name, item_category } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total count, or total value |
| **Microsoft Ads** | `items` / `ecomm_prodid` | `[ { id, price, name, quantity } ]` and Product IDs array |
| **Klaviyo** | `items` / `item` | Cart array or single item object |
| | `ItemNames` / `Categories` | Array of item names and unique categories |
| | `total_price` | Total order value |
| **Reddit CAPI** | `products` / `content_ids` | `[ { id, name, item_price, quantity, category } ]` |
| **Criteo** | `items` / `item` / `item_ids` | Items array, single item, or IDs array |
| **OpenAI Ads** | `products` / `amount` | Items array with minor unit amounts |
| **Rakuten** | `items` / `sku_ids` | `[ { sku, product_name, quantity, amount, optional_data.category } ]` |

---

## Installation

1. Download `template.tpl`.
2. In GTM (Server Container) → **Templates** → **Variable Templates** → **New**.
3. Click menu (**⋮**) → **Import** → select `template.tpl`.
4. Click **Save**.

---

## Author

**Md Kalimullah** ([LinkedIn](https://www.linkedin.com/in/kalimullahh/))

---

## License

Apache 2.0
