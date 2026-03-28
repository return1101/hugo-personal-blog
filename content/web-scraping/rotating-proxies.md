---
title: "Rotating Proxies — Avoiding Bans at Scale"
date: 2024-03-10
tags: ["proxies", "python", "scraping"]
---

## The Problem

At high volumes, a single IP gets banned instantly. A rotating proxy system distributes requests across many IPs to avoid detection.

## Simple Implementation

```python
import random
import requests

proxies_pool = [
    "http://user:pass@p1:port",
    "http://user:pass@p2:port",
]

def get_proxy():
    return {"http": random.choice(proxies_pool),
            "https": random.choice(proxies_pool)}

response = requests.get(url, proxies=get_proxy(), timeout=10)
```

## Provider Recommendations

- **Residential proxies** — highest success rate, most expensive
- **Datacenter proxies** — fast and cheap, easier to detect
- **Mobile proxies** — best for mobile app APIs
