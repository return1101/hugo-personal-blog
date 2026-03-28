---
title: "Scraping JS-rendered pages with Playwright"
date: 2024-02-20
tags: ["playwright", "javascript", "nodejs"]
---

## Overview

Pages that load data dynamically via JavaScript can't be scraped with simple HTTP requests. Playwright runs a real browser and gives you full access to the rendered DOM and JavaScript context.

## Setup

```bash
pip install playwright
playwright install chromium
```

## Basic Usage

```python
from playwright.sync_api import sync_playwright

with sync_playwright() as p:
    browser = p.chromium.launch(headless=True)
    page = browser.new_page()
    page.goto("https://example.com")
    # Access JS state directly
    data = page.evaluate("() => window.__INITIAL_STATE__")
    browser.close()
```

## Intercepting Network Requests

Instead of parsing the DOM, intercept the API calls the page makes:

```python
page.on("response", lambda r: print(r.url, r.status))
```
