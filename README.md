# Ultimate Conversion Array Mapper (Server)

Server-Side GTM variable template that maps incoming event `items` arrays to schemas for 13 ad and analytics APIs.

## What it handles

- Reads GA4 `items` and `item_category` through `item_category5` directly from Server Event Data (`getEventData('items')`), or maps custom keys from an Event Data array variable.
- Parses US and European prices (`$1,299.50`, `€75,09`, `1.299,50`) and decimal quantities (`"2.0"` to `2`), ignoring empty or missing IDs.
- Falls back to `keyIdAdditional` when primary `keyId` is missing, with optional Shopify feed ID formatting.
- Converts values to minor integer currency units for OpenAI (`0`-decimal such as `JPY`/`KRW`, `3`-decimal such as `KWD`/`BHD`, and `2`-decimal default).
- Supports custom key mapping (`optional_data_table`) and JSON string output (`jsonOutput`).

## Output formats by platform

| Platform | Output mode | Structure |
| :--- | :--- | :--- |
| Meta CAPI | `contents` | `[ { id, quantity, item_price } ]` |
| | `content_ids` / `num_items` / `value` | IDs array / integer / float |
| Google Ads | `ecomm_prodid` | `[ "101", "202" ]` |
| | `ecomm_totalvalue` | Float |
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: "retail" } ]` |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` |
| | `value` | Float |
| GA4 | `items` | `[ { item_id, item_name, price, quantity, item_category } ]` |
| | `item_ids` / `items_name` / `value` | IDs array / names array / float |
| TikTok CAPI | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | IDs array / integer / float |
| Twitter / X CAPI | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | IDs array / integer / float |
| Snapchat CAPI | `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | IDs array / integer / float |
| Pinterest CAPI | `contents` | `[ { id, item_price, quantity, item_name, item_category } ]` |
| | `content_ids` / `num_items` / `value` | IDs array / integer / float |
| Microsoft Ads | `items` / `ecomm_prodid` | `[ { id, price, name, quantity } ]` / IDs array |
| Klaviyo | `items` / `item` | Array or single item object |
| | `ItemNames` / `Categories` | String arrays |
| | `total_price` | Float |
| Reddit CAPI | `products` / `content_ids` | `[ { id, name, item_price, quantity, category } ]` / IDs array |
| Criteo | `items` / `item` / `item_ids` | Items array / single object / IDs array |
| OpenAI Ads | `products` / `amount` | Items array with minor currency units / integer |
| Rakuten | `items` / `sku_ids` | `[ { sku, product_name, quantity, amount, optional_data.category } ]` / IDs array |

## Install

1. Download `template.tpl`.
2. In GTM (Server container), open Templates, click New under Variable Templates, then click Import from the menu and select `template.tpl`.
3. Click Save.

## Author

Md Kalimullah ([LinkedIn](https://www.linkedin.com/in/kalimullahh/))

## License

Apache 2.0
