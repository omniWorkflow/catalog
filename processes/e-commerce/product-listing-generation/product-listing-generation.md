---
type: workflow
title: "Product Listing Generation"
description: "A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the specifications do not back up (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live, or rejects it."
tags: ["AI", "prompt chaining", "e-commerce", "product description", "content", "merchandising"]
category: "AI"
objects: [model/subjects/product/product/product.md, model/subjects/product/offering/offering.md, model/subjects/product/offering/catalog.md]
industries: [e-commerce]
model: product-listing-generation.bpmn
tests: product-listing-generation.feature
audit-accepted: ["M7 NotListed: the merchandiser who rejects the listing owns it; no one else is waiting on it, and the product simply stays unlisted"]
---

# Product Listing Generation

## Purpose

A product's supplier sheet goes through AI steps one after another: pull out the specifications (a merchandiser fills any that are missing), write the listing, check it for claims the specifications do not back up (rewritten once, then left to the merchandiser), and the merchandiser approves it before it goes live, or rejects it.

## Business objects

What it acts on (the first, the one it is about):

- [Product](../../../model/subjects/product/product/product.md)
- [Offering](../../../model/subjects/product/offering/offering.md)
- [Catalog](../../../model/subjects/product/offering/catalog.md)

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
- The merchandiser rejects the listing: it does not go live
