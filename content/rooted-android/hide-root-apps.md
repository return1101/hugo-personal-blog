---
title: "How to Hide Root from Banking Apps"
date: 2024-01-28
tags: ["magisk", "shamiko", "safetynet"]
---

## Overview

Shamiko + MagiskHide lets you pass Play Integrity checks even on banking apps and other root-detection-heavy software.

## Setup

1. Enable Zygisk in Magisk settings
2. Install **Shamiko** module from the Magisk repo
3. Install **LSPosed** for additional hooking capabilities
4. Add apps you want to hide root from to the **DenyList** in Magisk

## Troubleshooting

If an app still detects root, check for leftover Magisk files using the **MagiskDetector** app and add any flagged paths to your deny rules.
