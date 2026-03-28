---
title: "How to Extract the API from Any Mobile App"
date: 2024-01-15
tags: ["mitmproxy", "android", "api"]
---

## Overview

Every mobile app makes HTTP requests. With mitmproxy you can intercept them and replicate the calls directly — no more reverse engineering the app binary.

## Setup

```bash
pip install mitmproxy
mitmproxy --listen-port 8080 --ssl-insecure
# Set proxy on your phone -> 192.168.x.x:8080
# Install mitmproxy CA cert on device
```

## What to Look For

Once traffic is flowing through the proxy, look for:
- Auth tokens in headers (`Authorization: Bearer ...`)
- API endpoints and their parameters
- Request signatures or timestamps that need to be replicated
