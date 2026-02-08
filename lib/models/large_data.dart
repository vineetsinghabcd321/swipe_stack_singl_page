const String largeDataJson = '''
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
      "bills_count": "9",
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
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:ed426f09-1f2b-4ddd-988e-233787accce4",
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
            "cashback_text": "GET 1% BACK AS GOLD UPTO ₹200",
            "expiring_text": "₹%s expiring soon",
            "footer_text": "OVERDUE",
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://dg1qgqhnfu4m2.cloudfront.net/heartbeat/53ce56e0a12b11ec9ffdcf8085fda1bd.png"
            },
            "payment_amount": "₹2,15,705",
            "payment_tag": "OUTSTANDING",
            "sub_title": "XXXX XXXX 1236",
            "template_type": "your_bills_card_vertical",
            "title": "SBI"
          },
          "ctas": {
            "primary": {
              "background_color": "#ffffff",
              "title": "Pay ₹2.15L",
              "type": "deeplink"
            }
          }
        }
      },
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:56b9c321-f63e-4450-8cd0-e74dbe8276e1",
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
                "text": "OVERDUE"
              },
              "flip_count": 1,
              "flip_delay": 2000,
              "items": [
                {
                  "text": "Get 5% off on UPI payments"
                },
                {
                  "text": "OVERDUE"
                }
              ]
            },
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://dg1qgqhnfu4m2.cloudfront.net/heartbeat/53ce56e0a12b11ec9ffdcf8085fda1bd.png"
            },
            "payment_amount": "₹2,15,705",
            "payment_tag": "OUTSTANDING",
            "sub_title": "XXXX XXXX 1111",
            "template_type": "your_bills_card_vertical",
            "title": "SBI"
          },
          "ctas": {
            "primary": {
              "background_color": "#ffffff",
              "title": "Pay ₹2.15L",
              "type": "deeplink"
            }
          }
        }
      },
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:6e3eaefa-619c-4a11-9293-1a1a0f704fbf",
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
                "text": "OVERDUE"
              },
              "flip_count": 1,
              "flip_delay": 2000,
              "items": [
                {
                  "text": "Get 5% off on UPI payments"
                },
                {
                  "text": "OVERDUE"
                }
              ]
            },
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://dg1qgqhnfu4m2.cloudfront.net/heartbeat/53ce56e0a12b11ec9ffdcf8085fda1bd.png"
            },
            "payment_amount": "₹2,15,405",
            "payment_tag": "OUTSTANDING",
            "sub_title": "XXXX XXXX 1211",
            "template_type": "your_bills_card_vertical",
            "title": "SBI"
          },
          "ctas": {
            "primary": {
              "background_color": "#ffffff",
              "title": "Pay ₹2.15L",
              "type": "deeplink"
            }
          }
        }
      },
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
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:b6bce73a-541c-4577-bba4-af1dfcdefe51",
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
                  "text": "Get 5% off on UPI payments"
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
            "sub_title": "XXXX XXXX 5948",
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
      },
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:61253bde-0873-4c11-b148-9fd9a0a03852",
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
            "footer_text": "DUE TODAY",
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://dg1qgqhnfu4m2.cloudfront.net/heartbeat/aa501250a12c11ec9ffdcf8085fda1bd.png"
            },
            "payment_amount": "₹45,000",
            "payment_tag": "OUTSTANDING",
            "sub_title": "XXXX XXXX 3126",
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
      },
      {
        "entity_type": "card",
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:electricity_e3725576-0532-486e-a1bc-80e8731d943b",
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
            "flipper_config": {
              "final_stage": {
                "text": "DUE"
              },
              "flip_count": 1,
              "flip_delay": 2000,
              "items": [
                {
                  "text": "Get 5% off on UPI payments"
                },
                {
                  "text": "DUE"
                }
              ]
            },
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://d23irbddtnqndj.cloudfront.net/assets/biller/BESCOM000KAR01.gif"
            },
            "payment_amount": "₹200",
            "sub_title": "Kurt Orn",
            "template_type": "your_bills_card_vertical",
            "title": "BESCOM"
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
        "external_id": "card_1839f4a6-0e4c-4dc3-9fcf-f85234cba40a:mobile_postpaid_ba93f3f3-f435-44a1-aa24-7c7fc999ceaa",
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
            "flipper_config": {
              "final_stage": {
                "text": "DUE IN 3 DAYS"
              },
              "flip_count": 1,
              "flip_delay": 2000,
              "items": [
                {
                  "text": "Get 5% off on UPI payments"
                },
                {
                  "text": "DUE IN 3 DAYS"
                }
              ]
            },
            "logo": {
              "bg_color": "#ffffff",
              "shape": "rectangle",
              "url": "https://d23irbddtnqndj.cloudfront.net/assets/biller/ATPOST000NAT01.gif"
            },
            "payment_amount": "₹1,94,000",
            "sub_title": "Rajinder Kaur",
            "template_type": "your_bills_card_vertical",
            "title": "AIRTEL POSTPAID"
          },
          "ctas": {
            "primary": {
              "background_color": "#FFFFFF",
              "title": "Pay ₹1.94L",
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