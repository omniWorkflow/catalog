---
type: workflow
title: "Product Listing Generation"
description: "A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the shop may not make (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live."
tags: ["AI", "prompt chaining", "e-commerce", "product description", "content", "merchandising"]
category: "AI"
industries: [e-commerce]
model: product-listing-generation.bpmn
tests: product-listing-generation.feature
---

# Product Listing Generation

## Purpose

A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the shop may not make (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live.

## Industry

[E Commerce](../../../industry-patterns/e-commerce.md)

## Performers

- System
- Merchandiser

## Steps

In the model ([product-listing-generation.bpmn](product-listing-generation.bpmn)), each with its description there:

| Step | Element |
|---|---|
| Pull out the specifications | `Extract` |
| Fill the gaps | `Fill` |
| Write the listing | `Write` |
| Check the claims | `Claims` |
| Count the passes | `Count` |
| Merchandiser approves | `Approve` |
| Put it live | `Live` |

## Scenarios

[product-listing-generation.feature](product-listing-generation.feature):

- Complete and clean
- Gaps filled; a health claim rewritten
