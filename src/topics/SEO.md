---
title: "Search Engine Optimization"
---


# {{ page.title }}

SEO (Search Engine Optimization) is the practice of improving a website so it appears higher and more often in unpaid (organic) search engine results and AI-generated answers. Its main goal is to attract relevant visitors who are actively searching for the information, products, or services a site offers.

There are two separate objectives:

- **Indexing:** Make Google aware that your_site_domain.com exists.
- **Ranking:** Make the website appear when people search for Brush Alchemy and relevant creative topics.

Getting indexed is relatively straightforward. Ranking for competitive search terms takes time, relevant content and reputation.

## Register with Google Search Console

Go to [Google Search Console](https://search.google.com/search-console/).

1. Click **Add property**.
2. Select **Domain** rather than URL prefix.
3. Enter `your_site_domain.com`.
4. Google will provide a DNS TXT verification record.
5. Open your Cloudflare dashboard.
6. Select your domain and navigate to **DNS → Records → Add record**.
7. Select TXT, enter `@` as the name, and paste Google's verification value.
8. Save the record and return to Google to verify.

This registers both the www and non-www versions of your website.

Once verified, use **URL Inspection** to enter `https://your_site_domain.com/` and click **Request indexing**.

## Add SEO metadata

Codex should add the appropriate metadata to `index.html`, so it's available immediately without requiring JavaScript execution.

I'd suggest the following public-facing identity:

| Property      | Value                                                                                                                              |
| ------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| Title         | Brush Alchemy — Paint with Mathematics                                                                                             |
| Description   | Discover a new world of artistic expression where mathematics meets imagination. Brush Alchemy is an upcoming creative experience. |
| Canonical URL | [https://your_site_domain.com/](https://your_site_domain.com/)                                                      |
| Language      | English                                                                                                                            |
| Brand         | Brush Alchemy                                                                                                                      |

This establishes our identity without disclosing the underlying technology.

## Add search engine discovery files

Create `public/robots.txt`:

```
User-agent: *
Allow: /

Sitemap: https://your_site_domain.com/sitemap.xml
```

Create `public/sitemap.xml`:

```
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://your_site_domain.com/</loc>
  </url>
</urlset>
```

Once deployed, submit `sitemap.xml` under the **Sitemaps** section of Google Search Console.

## Social media appearance

This isn't strictly SEO, but it's equally important for marketing. When someone shares our website on Facebook, LinkedIn or other platforms, we want a beautiful preview rather than a plain URL.

You should create a dedicated social sharing image, using your existing artwork and branding.

YOUR_SITE_DOMAIN.COM

## Request indexing
Submit the sitemap and request indexing through Google Search Console.

You can periodically check whether Google has indexed the website by searching:

```
site:your_site_domain.com
```

Google may take several days or weeks to index a new website. Search Console is the more reliable way to monitor indexing status.

## Long-term SEO strategy

Eventually, you could target relevant phrases.

Example: For a digital art site target,
- Mathematical art
- Procedural art
- Creative mathematics
- Digital sculpture
- Generative art
- 3D artistic expression

