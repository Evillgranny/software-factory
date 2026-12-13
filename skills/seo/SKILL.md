---
name: seo
description: "Search fields and markup for a public page in every locale: research the queries people actually type, write the title, description, headings and alt text around them, and audit the page once it runs. Used by the copywriter for any public page, product, article or profile."
---

Prepare the page for search: $ARGUMENTS

## 1. Queries

For each locale, find what people actually type when they look for what the page offers: the search
engine's suggestions for a few seed phrases, the related searches, and the site's own search
statistics if the team has them. Keep the two or three queries that match the page's intent; a
query the page does not answer is not worth chasing.

## 2. Fields

Write, per locale, around the chosen queries and in the product's voice:

- **Title**: the main query near the start, specific to this page, about 60 characters at most, or
  the limit the repository sets.
- **Description**: what the reader gets from the page, about 150 characters at most; it is the
  snippet, not a list of keywords.
- **Headings**: one `h1` that says what the page is, then headings in order.
- **Slug**: short, readable, in the locale's language when the site localises its paths.
- **Image alt text**: what the image shows, for someone who cannot see it.
- **Link preview**: the title, description and image for social cards, when they differ.

## 3. Audit

Once the page runs (localhost, a preview or staging), check it as a search engine and a link preview
would see it:

- one `h1`, headings in order;
- title and description present, specific, within the limits;
- the canonical URL, and alternate links for every locale when the site has several;
- link-preview title, description and image;
- structured data of the right type, and valid;
- every image with meaningful alt text;
- the page indexable when it should be (no stray `noindex`), and listed in the sitemap.

Report one row per page and finding: the URL, what is wrong, the file and line that produce it when
you can find it, and the fix. Fixes in text are yours; fixes in code go to the architect.
