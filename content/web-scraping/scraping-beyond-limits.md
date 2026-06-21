---
title: "The Automation Forge: Scraping Beyond Limits"
date: 2026-03-28
tags: ["scraping", "automation", "performance", "engineering"]
draft: false
image: "/images/web-scraping/web-scraping.jpg"
description: "How to build scraping infrastructure that actually scales — choosing the right tools, understanding the tradeoffs, and thinking beyond the single script."
---

So you've got a script. It works. It pulls the data, ~~job done~~ ...until it doesn't. Until the site updates, or you need to run it on 50 targets instead of one, or it just stops working at 3am and you don't know why.

That's usually the moment people realize scraping isn't really about the code.

![Scraping and Automation Infrastructure](/images/web-scraping/web-scraping.jpg)

---

## 1. Picking the Right Tool for the Job

This is where most people ~~spend way too long debating~~ overthink it. There's no best library — there's just the right one for what you're actually trying to do.

The main question is simple: does the target need JavaScript to render the data, or is it already in the HTML response? Because if it's already there... you don't need a browser. Scrapy, Colly, reqwest — all of them will outperform Playwright in that scenario. Faster, lighter, easier to scale.

When the data only exists after JS runs client-side, you need a real browser engine. The tradeoff is memory and speed — and at scale, those tradeoffs ~~hurt~~ compound fast.

There's also a third path that people sleep on: intercepting the API calls the frontend is already making. No DOM scraping, no browser, just clean JSON. When it works, it's the best option. More stable too — ~~sites~~ layouts change, APIs tend not to.

---

## 2. What Changes When You Scale

Running something on your laptop and running it in production are ~~completely~~ two different problems.

Concurrency is the first thing that bites you. Memory is the second — headless browsers are expensive, and if you're spinning up too many of them, the math stops working. But honestly, the thing that gets people most is error handling... ~~or rather~~ the complete lack of it. At scale, failures aren't exceptions. They're expected. Retry logic, timeouts, circuit breakers — these aren't nice-to-haves, they're part of the architecture from day one.

---

## 3. Infrastructure vs. Code

There's a point in every serious scraping project where the bottleneck isn't the scraper anymore. It's everything around it. Where does the data go? How do you know if something broke? How do you redeploy cleanly when a target changes?

~~These are boring questions.~~ These are the questions that actually matter.

The DevOps section of this blog covers this in more depth. But the short version: treat your scrapers like any other production service. Logging, monitoring, deployment pipelines. If you can't observe it, you can't fix it when it breaks — and it will break.

---

## 4. Benchmark: Picking Your Stack

Numbers are more useful than opinions, so here's how common stacks compare on raw HTML extraction — same target, same machine, same network:

| Library | Language | Req/s | RAM (peak) | JS Support |
|---|---|---|---|---|
| Scrapy | Python | 1,200 | 180 MB | No |
| Colly | Go | 4,800 | 42 MB | No |
| Playwright | Node.js | 310 | 980 MB | Yes |
| reqwest + scraper | Rust | 6,100 | 18 MB | No |

The pattern holds up every time. Compiled languages win on throughput and memory. Browser-based tools are 10-15x slower but necessary when you actually need JS execution. Match the tool to the target, ~~not to what you already know~~ not to what's comfortable.

---

## What's Coming

Each article here is about a specific problem — something I actually ran into and had to figure out. No happy paths, no ideal conditions.

**The forge is running. Let's see what scales.**
