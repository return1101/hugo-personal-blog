---
title: "From requests and bs4 to TLS Fingerprinting — How I Got Into Web Scraping"
date: 2026-06-21
tags: ["story", "web scraping", "python", "tls", "journey"]
draft: false
description: "How I started with simple Python scripts and ended up deep into TLS fingerprints, proxy rotation and custom hardware setups — the honest version."
---

I don't have a CS background. **Self-taught, still learning.** ~~And ironically~~ I spent 4 years studying to eventually land a job in web scraping. Make that make sense.

It started about 6 years ago. I was an **SEO content writer** and **WordPress admin** — not exactly a hacker origin story. But I kept asking the same question: *why does this work so smoothly? What's actually happening when a page loads? Where does the data come from?*

That curiosity is what pushed me into programming. And it was hard — ~~genuinely hard~~ — because there was **no AI** to explain things or write code for me. Just documentation, Stack Overflow, and a lot of confusion.

---

## 1. My First Script

My first real independent script was embarrassingly simple:

```python
import requests
from bs4 import BeautifulSoup

url = 'http://example.com'

response = requests.get(url)
soup = BeautifulSoup(response.text, 'html.parser')

title = soup.title.text

print(title)
```

That's it. But when it ran and printed the title... it felt like a win. ~~A small one~~ but still.

After that, I started building real projects:

- [automation-scraper](https://github.com/return1101/automation-scraper/)
- [SEO-1st-page-Google-data-scrape](https://github.com/return1101/SEO-1st-page-Google-data-scrape)
- [ScrapyCrawlers](https://github.com/return1101/ScrapyCrawlers)

And a lot of custom scrapers I never published. But one question kept coming back: ***how does `requests` actually work under the hood?***

---

## 2. TLS Fingerprinting — When I Started Learning Networking

That question led me deep into **networking**. How a request actually travels from your machine to a server. Why **TCP/IP fingerprints** matter. Why **Datadome, Akamai, Cloudflare, PerimeterX and Kasada** are able to detect bots so accurately.

The answer, at least part of it, is the **OSI model**. If your traffic looks consistent — if it *feels* like a real user at every layer — you get through. If something is off, even at a level you'd never think about, ~~you're cooked~~ you're blocked.

But **TLS fingerprinting alone isn't enough**. Modern anti-bot systems also run strong JS challenges, and those are a different kind of problem. *A lot of spiders die there.*

---

## 3. Playwright and Selenium vs. Real Hardware

Playwright works. ~~Sort of.~~ But it's heavy — CPU, RAM, machines. And modern bot detection has gotten **very good** at identifying it. Same with Selenium. *They know.*

**Real hardware** is the cleaner answer. A rooted phone running real apps on a real connection doesn't look like infrastructure — because it isn't. But rooting is its own learning curve: which devices are supported, what the process looks like, what can break. And once you've done it, the next question hits you immediately: ***how do you scale this?***

---

## 4. How to Scale — The Hardest Question

Scaling scrapers is where most people give up. ~~And honestly~~ I understand why.

More machines means servers. Servers have **datacenter IPs**. Datacenter IPs have **Layer 4 fingerprints** that give you away immediately. You can work around it, but every solution opens another problem. It took me through what I can only describe as *every circle of hell and back.*

I did find approaches that work. But I won't document them here — partly because they're sensitive, and partly because ~~what works today~~ might not work tomorrow. *That's just the nature of this space.*

---

## 5. AI in Web Scraping

AI is a great assistant for learning and explaining. It genuinely helped me understand concepts faster than I would have on my own.

But **AI can't do reverse engineering for you**. It can't figure out why a specific anti-bot system is blocking you, or what fingerprint you're leaking, or how to adapt. *That part still requires you to think, test, and build things that actually work for your specific target.*

For big projects, you also hit the limits fast — captchas, billing, reliability. **You end up going back to the basics anyway.**

---

## Where I Am Now

I can't share most of my current work publicly — not because I want to gatekeep, but because publishing working bypass scripts isn't ethical, and they'd probably stop working the day after anyway.

What I can share is **the thinking behind it**. How I approach a new target, what I look for, what layers matter. *That's what this blog is for.*

The journey isn't over. Every new bot detection system breaks something I built and ~~breaks my nerves a little~~ teaches me something new. That's the deal.

---

*Started as an SEO writer. Still learning. Probably always will be.*

---

> Have questions, want to discuss something, or just want to say hi? **Leave a comment below** or find me on [YouTube](https://www.youtube.com/@return1101) and [TikTok](https://www.tiktok.com/@return1101.com) — I read everything.
