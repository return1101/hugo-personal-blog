---
title: "Give me 200: A Web Scraping Game With 18 Levels"
date: 2026-12-08
tags: ["web scraping", "game", "python", "learning"]
draft: false
image: "/images/web-scraping/giveme200.png"
description: "I built a web scraping game where a 200 is not the same as success: 18 levels, from your first request to browser fingerprinting. Play it with curl, Python, Go or anything that speaks HTTP."
---

**A 200 is not the same as success.** A page full of nonsense can come with a 200. Part of the job is knowing when the answer is a lie, a trap, or a request you should refuse.

That's the idea behind [**Give me 200**](https://giveme200.return1101.com/), a web scraping game I built to teach scraping the way I wish I had learned it: by getting things wrong and finding out why. ~~It's easy.~~ It is hard on purpose. Everything in the levels is invented.

![Level 17 passed with a platinum medal in Give me 200](/images/web-scraping/giveme200.png)

---

## How to play

You write the code, the game answers. Use curl, Python, Go or any language that can make an HTTP request.

1. Open [giveme200.return1101.com](https://giveme200.return1101.com/), press **Play** and sign in with GitHub.
2. Pick a level on your dashboard and copy your **API key**. Send it in a header with every request.
3. Find the answer in what comes back, usually a flag like `FLAG{...}`, and submit it.

Your first request:

```python
import requests

r = requests.get(
    "https://level0.giveme200.return1101.com/",
    headers={"Authorization": "Bearer YOUR_API_KEY"},
)
print(r.status_code)
print(r.text)
```

And your answer:

```python
r = requests.post(
    "https://giveme200.return1101.com/api/verify",
    headers={"Authorization": "Bearer YOUR_API_KEY"},
    json={"level": 0, "flag": "FLAG{...}"},
)
print(r.json())
```

Some levels want something other than a flag, and the dashboard tells you what to send.

---

## The 18 levels

### The basics (0–5)

| Level | Name | Your mission |
|---|---|---|
| 0 | Give me 200 | Make a request. |
| 1 | Heading | Extract the `<h1>`. |
| 2 | User-Agent | Say who you are. |
| 3 | Your message | Leave a note in your User-Agent. |
| 4 | Links | Extract every URL from the page. |
| 5 | Follow | Visit every link you found. |

### Manners and traps (6–10)

| Level | Name | Your mission |
|---|---|---|
| 6 | Honeypot | Follow the trail. Watch your step. |
| 7 | Respect robots.txt | Scrape the whole site, politely. |
| 8 | Sitemap | Nothing is linked. Find the site's own list of pages. |
| 9 | Another place | A shop that only serves visitors from Narnia. |
| 10 | Diacritics | Build an address from a French title. |

### Under the hood (11–14)

| Level | Name | Your mission |
|---|---|---|
| 11 | Dynamic pages | The data is in the page, but not where you see it. |
| 12 | Network tab | The page looks empty. Find where its data comes from. |
| 13 | Encoding is important | Find the encoding the server speaks. |
| 14 | Reverse engineering | An API that wants a token. |

### The real job (15–17)

| Level | Name | Your mission |
|---|---|---|
| 15 | The job | A client wants your help. Accept, or refuse. |
| 16 | The wall | Collect 500 products from a site that counts your requests. |
| 17 | Are you a real browser? | Get past the bouncer: bronze, silver, gold or platinum. |

Level 17 is the boss fight. Gold can be reached with a browser. **Platinum is for doing it without one**, and it shows in the Hall of fame. If you've read about [how I got into TLS fingerprinting](/web-scraping/how-i-got-into-web-scraping/), you know where this is going.

---

## Rules

- Levels open in order.
- Your flags are yours only: someone else's flag does not work for you.
- Some mistakes end a level, like falling into a trap or breaking `robots.txt`. Restart it and try again.
- At most 120 requests in 10 seconds from one IP.
- Scrape the levels, nothing else. No attacks on the server.

---

**Go get your 200.** [Start at level 0](https://giveme200.return1101.com/).
