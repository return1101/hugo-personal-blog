---
title: "Bypassing Cloudflare with Python and mitmproxy"
date: 2024-03-15
tags: ["python", "cloudflare", "mitmproxy", "bypass"]
---

## Overview

Cloudflare is one of the most common anti-bot protections you'll encounter when scraping. This guide covers how to use `mitmproxy` to intercept and analyze traffic, then replicate it in your scraper.

## Prerequisites

```bash
pip install mitmproxy requests
```

## Setting Up the Proxy

Configure mitmproxy to capture traffic:

```bash
mitmproxy --listen-port 8080 --ssl-insecure
```

## Extracting Headers

The key is to replicate the exact headers a real browser sends, including the `cf-clearance` cookie and TLS fingerprint (JA3).

```python
import requests

session = requests.Session()
session.headers.update({
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) ...",
    "cf-clearance": "your_clearance_cookie_here",
})

response = session.get("https://target.com/api/data")
print(response.json())
```

> **Note:** Only use these techniques on sites you have permission to scrape or for educational purposes.
