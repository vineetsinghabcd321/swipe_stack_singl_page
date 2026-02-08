const String smallData = '''
{
  "entity_type": "section",
  "external_id": "section_ab18b286-ff33-4072-992d-f3727c6809ff:ab18b286-ff33-4072-992d-f3727c6809ff",
  "template_name": "your_bills_section_horizontal",
  "template_properties": {
    "body": {
      "auto_scroll_enabled": true,
      "badge": {
        "cta": {
          "type": "deeplink"
        },
        "icon": "https://assets.dreamplug.in/octapaul/heartbeat/de0d37b0a85811edb942dd1d2dcae4c2.png"
      },
      "bills_count": "2",
      "cards_animation_config": {
        "count": 10,
        "delay": 3,
        "duration": "0.7"
      },
      "orientation": "vertical",
      "template_type": "your_bills_section_horizontal",
      "title": "UPCOMING BILLS"
    },
    "child_list": [
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:mobile_postpaid_8ff9f248-4001-44ce-8529-147dd589dc5f",
        "template_name": "your_bills_card_vertical",
        "template_properties": {
          "background": {
            "asset": {
              "type": "image",
              "url": "https://d1sofudel0ufia.cloudfront.net/fabrik/nba/0424f010a50211ecab1fc5eccc1abf56.png"
            },
            "color": {
              "colors": [
                "#FFFFFF"
              ],
              "direction": " TopLeft_BottomRight"
            }
          },
          "body": {
            "footer_text": "due today",
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://d23irbddtnqndj.cloudfront.net/assets/biller/VODA00000NAT96.gif"
            },
            "payment_amount": "₹200",
            "sub_title": "Miss Blake Murazik",
            "auto_pay_info": "autopay in 8 Days",
            "template_type": "your_bills_card_vertical",
            "title": "VIL"
          },
          "ctas": {
            "primary": {
              "background_color": "#FFFFFF",
              "title": "Pay ₹200",
              "type": "deeplink"
            }
          }
        }
      },
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:4cec06ba-7d8b-487c-a228-00da05dc2d4d",
        "template_name": "your_bills_card_vertical",
        "template_properties": {
          "background": {
            "color": {
              "colors": [
                "#FFFFFF"
              ],
              "direction": " TopLeft_BottomRight"
            }
          },
          "body": {
            "flipper_config": {
              "final_stage": {
                "text": "DUE TODAY"
              },
              "flip_count": 1,
              "flip_delay": 2000,
              "items": [
                {
                  "text": "GET 1% BACK AS GOLD UPTO ₹200"
                },
                {
                  "text": "DUE TODAY"
                }
              ]
            },
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://dg1qgqhnfu4m2.cloudfront.net/heartbeat/aa501250a12c11ec9ffdcf8085fda1bd.png"
            },
            "payment_amount": "₹45,000",
            "payment_tag": "OUTSTANDING",
            "auto_pay_info": "autopay in 5 Days",
            "sub_title": "XXXX XXXX 6582",
            "template_type": "your_bills_card_vertical",
            "title": "HDFC Bank"
          },
          "ctas": {
            "primary": {
              "background_color": "#ffffff",
              "title": "Pay ₹45,000",
              "type": "deeplink"
            }
          }
        }
      }
    ],
    "ctas": {
      "primary": {
        "title": "view all",
        "type": "deeplink"
      }
    }
  }
}
''';