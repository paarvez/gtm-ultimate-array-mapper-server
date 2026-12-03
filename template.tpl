___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Ultimate Conversion Array Mapper",
  "categories": [
    "UTILITY",
    "DATA_WAREHOUSING"
  ],
  "description": "Maps an input array of products to supported platform API schemas in Server-Side GTM (Meta CAPI, GA4, TikTok, Google Ads, Klaviyo, and more).",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "platform",
    "displayName": "Platform",
    "selectItems": [
      {
        "value": "meta",
        "displayValue": "Meta Conversions API"
      },
      {
        "value": "ga4",
        "displayValue": "Google Analytics 4"
      },
      {
        "value": "googleAds",
        "displayValue": "Google Ads (Remarketing & Conversions)"
      },
      {
        "value": "tiktok",
        "displayValue": "TikTok Conversions API"
      },
      {
        "value": "twitter",
        "displayValue": "Twitter/X Conversions API"
      },
      {
        "value": "microsoft",
        "displayValue": "Microsoft Ads"
      },
      {
        "value": "klaviyo",
        "displayValue": "Klaviyo"
      },
      {
        "value": "snapchat",
        "displayValue": "Snapchat"
      },
      {
        "value": "pinterest",
        "displayValue": "Pinterest"
      },
      {
        "value": "rakuten",
        "displayValue": "Rakuten"
      },
      {
        "value": "criteo",
        "displayValue": "Criteo"
      },
      {
        "value": "reddit",
        "displayValue": "Reddit"
      },
      {
        "value": "openAI",
        "displayValue": "OpenAI Ads"
      }
    ],
    "simpleValueType": true
  },
    {
      "type": "GROUP",
      "name": "return_parameters_group",
      "displayName": "Parameter to return",
      "groupStyle": "NO_ZIPPY",
      "subParams": [
          {
              "type": "RADIO",
              "name": "metaReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "contents [ { } ]",
                      "help": "Returns standard Meta contents array: [ { id, quantity, item_price } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "content_ids [ ]",
                      "help": "Returns array of product IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "content_name",
                      "displayValue": "content_name",
                      "help": "Returns product name string for single-product events"
                  },
                  {
                      "value": "content_category",
                      "displayValue": "content_category",
                      "help": "Returns category string for single-product events"
                  },
                  {
                      "value": "num_items",
                      "displayValue": "num_items",
                      "help": "Returns total count of items across all products (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total order value based on item prices and quantities"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "meta",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "ga4ReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "items",
                      "displayValue": "items [ { } ]",
                      "help": "Returns standard GA4 items array: [ { item_id, item_name, price, quantity, item_category... } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "item_ids [ ]",
                      "help": "Returns array of item IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "items_name",
                      "displayValue": "items_name [ ]",
                      "help": "Returns array of item names: [ 'T-Shirt', 'Jeans' ]"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total order value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "ga4",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "googleAdsReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "ecomm_prodid",
                      "displayValue": "ecomm_prodid [ ]",
                      "help": "Returns product IDs array matching Google Merchant Center feed for Dynamic Remarketing"
                  },
                  {
                      "value": "ecomm_totalvalue",
                      "displayValue": "ecomm_totalvalue",
                      "help": "Calculates total dynamic remarketing monetary value (number)"
                  },
                  {
                      "value": "items_retail",
                      "displayValue": "items [ { id, price, quantity, google_business_vertical: 'retail' } ]",
                      "help": "Returns modern Google Ads retail dynamic remarketing items array"
                  },
                  {
                      "value": "items_offline",
                      "displayValue": "items [ { productId, unitPrice, quantity } ]",
                      "help": "Returns items array for Google Ads Enhanced Conversions and Offline Conversions API"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total conversion value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "googleAds",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "tiktokReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "contents [ { } ]",
                      "help": "Returns TikTok contents array: [ { content_id, content_type, content_name, content_category, price, quantity } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "content_ids [ ]",
                      "help": "Returns array of content IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "content_name",
                      "displayValue": "content_name",
                      "help": "Returns content name string for single-product events"
                  },
                  {
                      "value": "content_category",
                      "displayValue": "content_category",
                      "help": "Returns content category string for single-product events"
                  },
                  {
                      "value": "quantity",
                      "displayValue": "quantity",
                      "help": "Returns total items quantity count (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total conversion value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "tiktok",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "twitterReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "contents [ { } ]",
                      "help": "Returns Twitter/X contents array: [ { content_id, content_name, content_type, num_items, content_price } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "content_ids [ ]",
                      "help": "Returns array of content IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "content_name",
                      "displayValue": "content_name",
                      "help": "Returns content name string for single-product events"
                  },
                  {
                      "value": "content_type",
                      "displayValue": "content_type",
                      "help": "Returns category string placed inside content_type"
                  },
                  {
                      "value": "num_items",
                      "displayValue": "num_items",
                      "help": "Returns total items quantity count (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total conversion value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "twitter",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "snapchatReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "contents [ { } ]",
                      "help": "Returns Snapchat contents array: [ { id, item_category, item_price, quantity } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "item_ids [ ]",
                      "help": "Returns array of item IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "content_name",
                      "displayValue": "content_name",
                      "help": "Returns content name string for single-product events"
                  },
                  {
                      "value": "item_category",
                      "displayValue": "item_category",
                      "help": "Returns item category string for single-product events"
                  },
                  {
                      "value": "num_items",
                      "displayValue": "number_items",
                      "help": "Returns total items quantity count (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "price",
                      "help": "Calculates total order price (number)"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "snapchat",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "pinterestReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "contents [ { } ]",
                      "help": "Returns Pinterest contents array: [ { id, item_price, quantity, item_name, item_category } ]"
                  },
                  {
                      "value": "content_ids",
                      "displayValue": "content_ids [ ]",
                      "help": "Returns array of product IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "item_name",
                      "displayValue": "item_name",
                      "help": "Returns product name string for single-product events"
                  },
                  {
                      "value": "item_category",
                      "displayValue": "item_category",
                      "help": "Returns category string for single-product events"
                  },
                  {
                      "value": "num_items",
                      "displayValue": "num_items",
                      "help": "Returns total items count (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total conversion value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "pinterest",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "microsoftReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "items",
                      "displayValue": "items [ { } ]",
                      "help": "Returns Microsoft Advertising items array: [ { id, price, name, quantity } ]"
                  },
                  {
                      "value": "item_ids",
                      "displayValue": "ecomm_prodid [ ]",
                      "help": "Returns array of Merchant Center product IDs for UET dynamic remarketing"
                  },
                  {
                      "value": "value",
                      "displayValue": "revenue_value",
                      "help": "Calculates total conversion revenue value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "microsoft",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "klaviyoReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "items",
                      "displayValue": "items [ { } ]",
                      "help": "Returns Klaviyo items array: [ { ProductID, ProductName, Quantity, ItemPrice, ImageURL, ProductCategories } ]"
                  },
                  {
                      "value": "item",
                      "displayValue": "item [ { } ]",
                      "help": "Returns single item object for single-product events (e.g. Added to Cart, Viewed Product)"
                  },
                  {
                      "value": "names",
                      "displayValue": "ItemNames [ ]",
                      "help": "Returns array of product names: [ 'T-Shirt', 'Jeans' ] for dynamic email flows"
                  },
                  {
                      "value": "categories",
                      "displayValue": "Categories [ ]",
                      "help": "Returns array of unique category strings: [ 'Apparel', 'Footwear' ] for flows"
                  },
                  {
                      "value": "value",
                      "displayValue": "total_price",
                      "help": "Calculates total order value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "klaviyo",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "criteoReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "items",
                      "displayValue": "items [ { } ]",
                      "help": "Returns Criteo items array: [ { id, price, quantity } ]"
                  },
                  {
                      "value": "item",
                      "displayValue": "item [ { } ]",
                      "help": "Returns single item object: { id, price, quantity }"
                  },
                  {
                      "value": "item_ids",
                      "displayValue": "item_ids [ ]",
                      "help": "Returns array of item IDs: [ '28', '101' ]"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "criteo",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "redditReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "products",
                      "displayValue": "products [ { } ]",
                      "help": "Returns Reddit products array: [ { id, name, category, item_price, quantity } ]"
                  },
                  {
                      "value": "item_ids",
                      "displayValue": "content_ids [ ]",
                      "help": "Returns array of product IDs: [ '28', '101' ]"
                  },
                  {
                      "value": "item_count",
                      "displayValue": "item_count",
                      "help": "Returns total items count (integer)"
                  },
                  {
                      "value": "value",
                      "displayValue": "value",
                      "help": "Calculates total conversion value"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "reddit",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "rakutenReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "items",
                      "displayValue": "items [ { } ]",
                      "help": "Returns Rakuten items array: [ { sku, product_name, quantity, amount, optional_data: { category } } ]"
                  },
                  {
                      "value": "item_ids",
                      "displayValue": "sku_ids [ ]",
                      "help": "Returns array of SKU IDs: [ '28', '101' ]"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "rakuten",
                      "type": "EQUALS"
                  }
              ]
          },
          {
              "type": "RADIO",
              "name": "openAIReturnParameter",
              "displayName": "",
              "radioItems": [
                  {
                      "value": "contents",
                      "displayValue": "products [ { } ]",
                      "help": "Returns OpenAI products array with amount converted to minor units (e.g. cents)"
                  },
                  {
                      "value": "amount",
                      "displayValue": "amount",
                      "help": "Calculates total value in minor currency units"
                  }
              ],
              "simpleValueType": true,
              "enablingConditions": [
                  {
                      "paramName": "platform",
                      "paramValue": "openAI",
                      "type": "EQUALS"
                  }
              ]
          }
      ]
  },
  {
    "type": "CHECKBOX",
    "name": "getGa4Items",
    "checkboxText": "Use items from Event Data (getEventData)?",
    "help": "When checked, automatically extracts items, categories, prices, and quantities directly from incoming GA4 Event Data.",
    "simpleValueType": true,
    "defaultValue": true
  },
  {
    "type": "TEXT",
    "name": "inputArray",
    "displayName": "Input Array Variable",
    "help": "Select your custom Server Event Data variable if not using standard GA4 items.",
    "valueHint": "{{Event Data - items}}",
    "simpleValueType": true,
    "enablingConditions": [
      {
        "paramName": "getGa4Items",
        "paramValue": false,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "keys_group",
    "displayName": "Input Array Keys",
    "groupStyle": "ZIPPY_CLOSED",
    "enablingConditions": [
      {
        "paramName": "getGa4Items",
        "paramValue": false,
        "type": "EQUALS"
      }
    ],
    "subParams": [
      {
        "type": "TEXT",
        "name": "keyId",
        "displayName": "Product ID/SKU Key",
      "help": "The property name for product ID or SKU in your source array. Defaults to 'item_id'.",
      "simpleValueType": true,
      "valueHint": "item_id",
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "useAdditionalKeyId",
        "checkboxText": "Use additional Product ID/SKU Key Source",
        "simpleValueType": true,
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "keyIdAdditional",
            "displayName": "Additional Product ID/SKU Key",
            "simpleValueType": true,
            "valueHint": "productId",
            "enablingConditions": [
              {
                "paramName": "useAdditionalKeyId",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "formatIdInShopifyFormat",
        "checkboxText": "Format Product ID in Shopify Product Feed format",
        "simpleValueType": true,
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "content_ids", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "item_ids", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "shopifyKeyVariant",
            "displayName": "Product Variant ID Key",
            "simpleValueType": true,
            "valueHint": "variant_id",
            "enablingConditions": [
              {
                "paramName": "formatIdInShopifyFormat",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "shopifyMarketCode",
            "displayName": "Shopify Market Code",
            "simpleValueType": true,
            "valueHint": "US",
            "enablingConditions": [
              {
                "paramName": "formatIdInShopifyFormat",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyName",
        "displayName": "Product Name Key",
      "help": "The property name for product name in your source array. Defaults to 'item_name'.",
      "simpleValueType": true,
      "valueHint": "item_name",
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "content_name", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items_name", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "content_name", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "content_name", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "content_name", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "item_name", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "names", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyPrice",
        "displayName": "Product Price Key",
      "help": "The property name for unit price in your source array. Defaults to 'price'. Automatically cleans string prices ($700.00 -> 700).",
      "simpleValueType": true,
      "valueHint": "price",
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "amount", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyQuantity",
        "displayName": "Product Quantity Key",
      "help": "The property name for quantity in your source array. Defaults to 'quantity'. Automatically cleans strings to integers ('1' -> 1).",
      "simpleValueType": true,
      "valueHint": "quantity",
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "num_items", "type": "EQUALS" },
          { "paramName": "metaReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAdsReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "quantity", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "num_items", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "num_items", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "num_items", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoftReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "item_count", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakutenReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "amount", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyCategory",
        "displayName": "Product Category Key",
        "help": "The property name for product category in your source array. Defaults to 'item_category'.",
        "simpleValueType": true,
        "valueHint": "item_category",
        "enablingConditions": [
          { "paramName": "metaReturnParameter", "paramValue": "content_category", "type": "EQUALS" },
          { "paramName": "ga4ReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktokReturnParameter", "paramValue": "content_category", "type": "EQUALS" },
          { "paramName": "twitterReturnParameter", "paramValue": "content_type", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snapchatReturnParameter", "paramValue": "item_category", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterestReturnParameter", "paramValue": "item_category", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "categories", "type": "EQUALS" },
          { "paramName": "redditReturnParameter", "paramValue": "products", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "googleBusinessVertical",
        "displayName": "Google Business Vertical",
        "simpleValueType": true,
        "valueHint": "retail",
        "defaultValue": "retail",
        "enablingConditions": [
          { "paramName": "googleAdsReturnParameter", "paramValue": "items_retail", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyImg",
        "displayName": "Product Image URL Key",
        "simpleValueType": true,
        "valueHint": "image_url",
        "enablingConditions": [
          { "paramName": "klaviyoReturnParameter", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyoReturnParameter", "paramValue": "item", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyCurrency",
        "displayName": "Currency Key",
        "simpleValueType": true,
        "valueHint": "currency",
        "enablingConditions": [
          { "paramName": "openAIReturnParameter", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openAIReturnParameter", "paramValue": "amount", "type": "EQUALS" }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "optional_data_group",
    "displayName": "Additional Parameters",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "optional_data_table",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Source Array Key",
            "name": "key",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Output Target Key",
            "name": "value",
            "type": "TEXT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "formatting_group",
    "displayName": "Output Formatting",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "jsonOutput",
        "checkboxText": "Output as JSON string?",
        "simpleValueType": true
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const createRegex = require('createRegex');
const getEventData = require('getEventData');
const getType = require('getType');
const JSON = require('JSON');
const makeNumber = require('makeNumber');
const makeInteger = require('makeInteger');
const makeString = require('makeString');
const makeTableMap = require('makeTableMap');
const Math = require('Math');
const Object = require('Object');
const testRegex = require('testRegex');

const useGa4Array = data.getGa4Items;
const inputArray = useGa4Array ? getEventData('items') : data.inputArray;
const keyId = useGa4Array ? 'item_id' : data.keyId || 'item_id';
const keyCurrency = useGa4Array ? 'currency' : data.keyCurrency || 'currency';
const keyPrice = useGa4Array ? 'price' : data.keyPrice || 'price';
const keyQuantity = useGa4Array ? 'quantity' : data.keyQuantity || 'quantity';
const keyName = useGa4Array ? 'item_name' : data.keyName || 'item_name';
const keyImg = data.keyImg || 'image_url';
let keyCategory = useGa4Array ? ['item_category', 'item_category2', 'item_category3', 'item_category4', 'item_category5'] : (data.keyCategory ? [data.keyCategory] : ['item_category']);
let lastCategory = keyCategory[keyCategory.length - 1];

const optionalData = data.optional_data_table ? makeTableMap(data.optional_data_table, 'key', 'value') : undefined;
const categoryRegex = createRegex('item_category.*');

if (getType(inputArray) !== 'array' || !inputArray.length) return;

function getId(item) {
  if (!item) return undefined;
  let id = item[keyId];
  if (!id && data.useAdditionalKeyId && data.keyIdAdditional && item[data.keyIdAdditional]) {
    id = item[data.keyIdAdditional];
  }
  if (data.formatIdInShopifyFormat && data.shopifyKeyVariant && item[data.shopifyKeyVariant]) {
    const marketCode = data.shopifyMarketCode || 'ZZ';
    if (id) id = 'shopify_' + marketCode + '_' + id + '_' + item[data.shopifyKeyVariant];
  }
  return id;
}

function setAdditionalParameters(targetItem, item, opt) {
  if (!opt) return targetItem;
  for (let k in opt) {
    targetItem[opt[k]] = item[k];
  }
  return targetItem;
}

function getGa4CategoryKeys(item) {
  if (useGa4Array) {
    const categoryKeys = Object.entries(item).filter((entry) => testRegex(categoryRegex, entry[0]));
    return categoryKeys.map((c) => c[0]);
  }
  return keyCategory;
}

function getItemCategory(item) {
  if (!item) return undefined;
  if (useGa4Array) {
    const keys = getGa4CategoryKeys(item);
    for (let i = keys.length - 1; i >= 0; i--) {
      if (item[keys[i]]) return item[keys[i]];
    }
    return undefined;
  }
  return item[lastCategory];
}

function setGA4Categories(targetItem, item) {
  if (!keyCategory || keyCategory.length === 0) return targetItem;
  if (useGa4Array) {
    const keys = getGa4CategoryKeys(item);
    for (let i = 0; i < keys.length; i++) {
      targetItem[keys[i]] = item[keys[i]];
    }
    return targetItem;
  }
  if (keyCategory.length === 1 && getType(item[keyCategory[0]]) === 'array') {
    for (let i = 0; i < item[keyCategory[0]].length; i++) {
      const idx = i === 0 ? '' : (i + 1);
      targetItem['item_category' + idx] = item[keyCategory[0]][i];
    }
    return targetItem;
  } else if (keyCategory.length > 0) {
    for (let i = 0; i < keyCategory.length; i++) {
      const idx = i === 0 ? '' : (i + 1);
      targetItem['item_category' + idx] = item[keyCategory[i]];
    }
  }
  return targetItem;
}

function runTask() {
  const platform = data.platform;
  const returnParameter = data[platform + 'ReturnParameter'];

  let result;
  switch (returnParameter) {
    case 'contents':
      result = getContents(inputArray, platform);
      break;
    case 'items':
      result = getItems(inputArray, platform);
      break;
    case 'items_retail':
      result = getGoogleAdsRetailItems(inputArray);
      break;
    case 'items_offline':
      result = getGoogleAdsOfflineItems(inputArray);
      break;
    case 'products':
      result = getProducts(inputArray, platform);
      break;
    case 'item':
      result = getItem(inputArray, platform);
      break;
    case 'content_ids':
    case 'item_ids':
    case 'sku_ids':
    case 'ecomm_prodid':
      result = getIdsArray(inputArray);
      break;
    case 'content_name':
    case 'item_name':
      result = getSingleName(inputArray, keyName);
      break;
    case 'items_name':
    case 'names':
      result = getNamesArray(inputArray, keyName);
      break;
    case 'content_category':
    case 'item_category':
    case 'content_type':
      result = getSingleCategory(inputArray, lastCategory);
      break;
    case 'categories':
      result = getCategoriesArray(inputArray, lastCategory);
      break;
    case 'num_items':
    case 'quantity':
    case 'item_count':
      result = getTotalQuantity(inputArray, keyQuantity);
      break;
    case 'value':
    case 'amount':
    case 'ecomm_totalvalue':
      result = getValue(inputArray, platform);
      break;
  }

  if (result !== undefined && data.jsonOutput) {
    return JSON.stringify(result);
  }
  return result;
}

function getGoogleAdsRetailItems(arr) {
  const vertical = data.googleBusinessVertical || 'retail';
  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let itemObj = {
      id: cleanId(getId(arr[i])),
      price: cleanPrice(arr[i][keyPrice]),
      quantity: cleanQuantity(arr[i][keyQuantity]),
      google_business_vertical: vertical
    };
    if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
    items.push(itemObj);
  }
  return items;
}

function getGoogleAdsOfflineItems(arr) {
  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let itemObj = {
      productId: cleanId(getId(arr[i])),
      unitPrice: cleanPrice(arr[i][keyPrice]),
      quantity: cleanQuantity(arr[i][keyQuantity])
    };
    if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
    items.push(itemObj);
  }
  return items;
}

function getContents(arr, platform) {
  let contents = [];

  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let qt = cleanQuantity(arr[i][keyQuantity]);

    if (platform === 'meta') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        quantity: qt,
        item_price: cleanPrice(arr[i][keyPrice])
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      contents.push(itemObj);
    }

    if (platform === 'snapchat') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        item_category: getItemCategory(arr[i]),
        item_price: cleanPrice(arr[i][keyPrice]),
        quantity: qt
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      contents.push(itemObj);
    }

    if (platform === 'tiktok') {
      let formattedItem = {
        content_id: cleanId(getId(arr[i])),
        price: cleanPrice(arr[i][keyPrice]),
        content_name: arr[i][keyName],
        content_category: getItemCategory(arr[i]),
        quantity: qt,
        content_type: 'product'
      };
      if (optionalData) setAdditionalParameters(formattedItem, arr[i], optionalData);
      contents.push(formattedItem);
    }

    if (platform === 'twitter') {
      let itemObj = {
        content_id: cleanId(getId(arr[i])),
        content_price: cleanPrice(arr[i][keyPrice]),
        content_name: arr[i][keyName],
        num_items: qt,
        content_type: 'product'
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      contents.push(itemObj);
    }

    if (platform === 'pinterest') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        item_price: cleanPrice(arr[i][keyPrice]),
        item_name: arr[i][keyName],
        item_category: getItemCategory(arr[i]),
        quantity: qt
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      contents.push(itemObj);
    }

    if (platform === 'openAI') {
      const currency = (arr[0] && arr[0][keyCurrency]) || getEventData(keyCurrency);
      let itemObj = {
        id: cleanId(getId(arr[i])),
        name: arr[i][keyName] ? makeString(arr[i][keyName]) : undefined,
        quantity: qt,
        amount: convertCurrencyValueToMinorUnit(cleanPrice(arr[i][keyPrice]), currency),
        content_type: 'product',
        currency: currency
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      contents.push(itemObj);
    }
  }

  return contents;
}

function getItems(arr, platform) {
  if (platform === 'ga4' && useGa4Array) return arr;

  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let qt = cleanQuantity(arr[i][keyQuantity]);

    if (platform === 'ga4') {
      let ga4Item = {
        item_id: cleanId(getId(arr[i])),
        price: cleanPrice(arr[i][keyPrice]),
        quantity: qt,
        item_name: arr[i][keyName]
      };
      ga4Item = setGA4Categories(ga4Item, arr[i]);
      if (optionalData) setAdditionalParameters(ga4Item, arr[i], optionalData);
      items.push(ga4Item);
    }

    if (platform === 'microsoft') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        price: cleanPrice(arr[i][keyPrice]),
        name: arr[i][keyName],
        quantity: qt
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      items.push(itemObj);
    }

    if (platform === 'klaviyo') {
      let cat = [];
      let cVal = getItemCategory(arr[i]);
      if (cVal) cat.push(cVal);
      let itemObj = {
        ProductID: cleanId(getId(arr[i])),
        ProductName: arr[i][keyName],
        Quantity: qt,
        ItemPrice: cleanPrice(arr[i][keyPrice]),
        ImageURL: arr[i][keyImg],
        Categories: cat
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      items.push(itemObj);
    }

    if (platform === 'criteo') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        price: cleanPrice(arr[i][keyPrice]),
        quantity: qt
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      items.push(itemObj);
    }

    if (platform === 'rakuten') {
      let itemObj = {
        sku: cleanId(getId(arr[i])),
        product_name: arr[i][keyName],
        quantity: qt,
        amount: cleanPrice(arr[i][keyPrice]),
        optional_data: {}
      };
      if (optionalData) setAdditionalParameters(itemObj.optional_data, arr[i], optionalData);
      items.push(itemObj);
    }
  }

  return items;
}

function getProducts(arr, platform) {
  if (platform === 'reddit') {
    let prods = [];
    for (let i = 0; i < arr.length; i++) {
      if (!arr[i]) continue;
      let itemObj = {
        id: cleanId(getId(arr[i])),
        item_price: cleanPrice(arr[i][keyPrice]),
        quantity: cleanQuantity(arr[i][keyQuantity]),
        name: arr[i][keyName],
        category: getItemCategory(arr[i])
      };
      if (optionalData) setAdditionalParameters(itemObj, arr[i], optionalData);
      prods.push(itemObj);
    }
    return prods;
  }
  return getContents(arr, platform);
}

function getItem(arr, platform) {
  if (!arr[0]) return;
  if (platform === 'criteo') {
    let itemObj = {
      id: cleanId(getId(arr[0])),
      price: cleanPrice(arr[0][keyPrice]),
      quantity: cleanQuantity(arr[0][keyQuantity])
    };
    if (optionalData) setAdditionalParameters(itemObj, arr[0], optionalData);
    return itemObj;
  }
  let cat = [];
  let cVal = getItemCategory(arr[0]);
  if (cVal) cat.push(cVal);
  let itemObj = {
    ProductID: cleanId(getId(arr[0])),
    ProductName: arr[0][keyName],
    Quantity: cleanQuantity(arr[0][keyQuantity]),
    ItemPrice: cleanPrice(arr[0][keyPrice]),
    ImageURL: arr[0][keyImg],
    Categories: cat
  };
  if (optionalData) setAdditionalParameters(itemObj, arr[0], optionalData);
  return itemObj;
}

function getValue(arr, platform) {
  const value = getTotalValue(arr, keyPrice, keyQuantity);
  if (platform === 'openAI') {
    const currency = (arr[0] && arr[0][keyCurrency]) || getEventData(keyCurrency);
    return convertCurrencyValueToMinorUnit(value, currency);
  }
  return value;
}

function toFixed2(value) {
  if (value === undefined || value === null || value === '') return 0;
  const rounded = Math.round(makeNumber(value) * 100) / 100;
  return rounded === 0 ? 0 : rounded;
}

function parseMonetaryNumber(val) {
  const valType = getType(val);
  if (valType === 'number') {
    return val * 0 === 0 ? val : undefined;
  }
  if (valType !== 'string') return undefined;
  const str = val.trim();
  if (!str) return undefined;
  const lower = str.toLowerCase();
  if (lower === 'undefined' || lower === 'null' || lower === 'nan') return undefined;

  const isNeg = str.charAt(0) === '-';
  let clean = '';
  for (let i = 0; i < str.length; i = i + 1) {
    const ch = str.charAt(i);
    if ((ch >= '0' && ch <= '9') || ch === '.' || ch === ',') {
      clean = clean + ch;
    }
  }
  if (!clean) return undefined;

  const lastDot = clean.lastIndexOf('.');
  const lastComma = clean.lastIndexOf(',');
  if (lastDot !== -1 && lastComma !== -1) {
    if (lastComma > lastDot) {
      clean = clean.split('.').join('').split(',').join('.');
    } else {
      clean = clean.split(',').join('');
    }
  } else if (lastComma !== -1) {
    const commaParts = clean.split(',');
    if (commaParts.length === 2 && commaParts[1].length >= 1 && commaParts[1].length <= 2) {
      clean = commaParts[0] + '.' + commaParts[1];
    } else {
      clean = clean.split(',').join('');
    }
  }

  if (!clean || clean === '.') return undefined;
  const parsed = makeNumber(isNeg ? '-' + clean : clean);
  return parsed * 0 === 0 ? parsed : undefined;
}

function cleanPrice(val) {
  const parsed = parseMonetaryNumber(val);
  if (parsed === undefined) return 0;
  return toFixed2(parsed);
}

function cleanQuantity(val) {
  if (val === undefined || val === null || val === '') return 1;
  const valType = getType(val);
  if (valType !== 'number' && valType !== 'string') return 1;
  let parsed = makeNumber(val);
  if (parsed * 0 !== 0) {
    parsed = parseMonetaryNumber(val);
  }
  if (parsed === undefined) return 1;
  const qty = Math.floor(parsed);
  if (qty * 0 !== 0 || qty <= 0) return 1;
  return qty;
}

function cleanId(val) {
  if (val === undefined || val === null) return '';
  return makeString(val).trim();
}

function getIdsArray(arr) {
  let ids = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    const id = cleanId(getId(arr[i]));
    if (id) ids.push(id);
  }
  return ids;
}

function getNamesArray(arr, nameKey) {
  let names = [];
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] && arr[i][nameKey]) names.push(makeString(arr[i][nameKey]));
  }
  return names;
}

function getCategoriesArray(arr, catKey) {
  let cats = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let c = useGa4Array ? getItemCategory(arr[i]) : arr[i][catKey];
    if (c) {
      let str = makeString(c).trim();
      if (str && cats.indexOf(str) === -1) {
        cats.push(str);
      }
    }
  }
  return cats;
}

function getSingleName(arr, nameKey) {
  if (arr.length !== 1 || !arr[0]) return '';
  return arr[0][nameKey] ? makeString(arr[0][nameKey]) : '';
}

function getSingleCategory(arr, catKey) {
  if (arr.length !== 1 || !arr[0]) return '';
  let c = useGa4Array ? getItemCategory(arr[0]) : arr[0][catKey];
  return c ? makeString(c) : '';
}

function getTotalValue(arr, priceKey, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let pr = cleanPrice(arr[i][priceKey]);
    let qt = cleanQuantity(arr[i][qtyKey]);
    total = total + (pr * qt);
  }
  return toFixed2(total);
}

function getTotalQuantity(arr, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    total = total + cleanQuantity(arr[i][qtyKey]);
  }
  return total;
}

function convertCurrencyValueToMinorUnit(value, currency) {
  if (!value) return 0;
  const zeroDecimalCurrencies = [
    'BIF', 'CLP', 'DJF', 'GNF', 'IDR', 'ISK',
    'JPY', 'KMF', 'KRW', 'MGA', 'PYG', 'RWF',
    'UGX', 'VND', 'VUV', 'XAF', 'XOF', 'XPF'
  ];
  const threeDecimalCurrencies = ['BHD', 'IQD', 'JOD', 'KWD', 'LYD', 'OMR', 'TND'];
  const upperCurrency = currency ? makeString(currency).toUpperCase() : '';
  let multiplier = 100;
  if (zeroDecimalCurrencies.indexOf(upperCurrency) !== -1) multiplier = 1;
  else if (threeDecimalCurrencies.indexOf(upperCurrency) !== -1) multiplier = 1000;
  return makeInteger(toFixed2(value * multiplier));
}

return runTask();


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "items"
              },
              {
                "type": 1,
                "string": "currency"
              }
            ]
          }
        },
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []
setup: ''


___NOTES___

Developer: Md Kalimullah (Web Analytics Pro)
LinkedIn: https://www.linkedin.com/in/kalimullahh/
