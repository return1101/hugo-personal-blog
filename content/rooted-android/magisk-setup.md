---
title: "Root Android with Magisk — Without Losing Data"
date: 2024-02-10
tags: ["magisk", "android", "root"]
---

## Overview

Magisk is the gold standard root manager — it supports modules, systemless root and can pass SafetyNet/Play Integrity checks when configured correctly.

## Steps

1. **Unlock bootloader** — enable Developer Options, run `adb reboot bootloader`, then `fastboot flashing unlock`
2. **Extract boot.img** from your stock firmware
3. **Patch it** — copy boot.img to your phone, open Magisk app, tap "Install" → "Select and Patch a File"
4. **Flash** — `fastboot flash boot magisk_patched.img`
5. **Install Magisk Manager** from the APK on GitHub

> Your data stays intact throughout this process.
