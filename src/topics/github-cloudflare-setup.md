---
title: GitHub Pages Custom Domain
---


# {{ page.title }}

## Cloudflare for Custom Domain Setup

This guide connects a root custom domain (`yourdomain.com`) purchased on Cloudflare to a GitHub Pages project repository (`<yourusername>.github.io/<repo-name>`) with full HTTPS encryption, automatic `www` redirects, and Cloudflare analytics.

---

## Phase 1: Claim the Domain on GitHub
1. Open your project repository on GitHub and go to **Settings** > **Pages**.
2. Under **Custom domain**, enter `yourdomain.com` (do not include `https://` or `/repo-name`) and click **Save**.
3. Leave this tab open and ignore any DNS warnings for now.

> **Note on Site Paths:** Because GitHub serves your project at `https://yourdomain.com` instead of `/repo-name`, update any `baseURL` settings or hardcoded asset links in your code to point to `/` instead of `/repo-name`.

---

## Phase 2: Add DNS Records in Cloudflare (Gray Cloud First)
1. Log into your **Cloudflare Dashboard**, select your domain, and go to **DNS** > **Records**.
2. Add the following **9 records** with **Proxy status** temporarily turned **OFF (DNS Only / Gray Cloud)**:

| Type | Name | Content / Target | Proxy Status | TTL |
| :--- | :--- | :--- | :--- | :--- |
| **A** | `@` | `185.199.108.153` | DNS Only (Gray cloud) | Auto |
| **A** | `@` | `185.199.109.153` | DNS Only (Gray cloud) | Auto |
| **A** | `@` | `185.199.110.153` | DNS Only (Gray cloud) | Auto |
| **A** | `@` | `185.199.111.153` | DNS Only (Gray cloud) | Auto |
| **AAAA** | `@` | `2606:50c0:8000::153` | DNS Only (Gray cloud) | Auto |
| **AAAA** | `@` | `2606:50c0:8001::153` | DNS Only (Gray cloud) | Auto |
| **AAAA** | `@` | `2606:50c0:8002::153` | DNS Only (Gray cloud) | Auto |
| **AAAA** | `@` | `2606:50c0:8003::153` | DNS Only (Gray cloud) | Auto |
| **CNAME** | `www` | `<yourusername>.github.io` | DNS Only (Gray cloud) | Auto |

* **Do not** include `/repo-name` in the CNAME target.
* **Do not** add an `ANAME` record.
* **Why Gray Cloud First?** Cloudflare's proxy masks GitHub's IP addresses, which blocks GitHub from verifying your domain and issuing its Let's Encrypt SSL certificate.

---

## Phase 3: Enable HTTPS on GitHub
1. Return to your GitHub repository's **Settings** > **Pages** tab.
2. Wait 5 to 15 minutes (or click **Check again**) until the banner turns green and says **DNS check successful**.
3. Wait a few more minutes for GitHub to generate your certificate, refresh the page, and check the **Enforce HTTPS** box.

---

## Phase 4: Turn On Cloudflare SSL & Proxy (Orange Cloud)
1. In your domain sidebar, go to **SSL/TLS** > **Overview** and set encryption mode to **Full (strict)**. *(Never use "Flexible," as it causes infinite redirect loops).*
2. Go back to **DNS** > **Records** and edit all 9 records to switch **Proxy status** to **Proxied (Orange Cloud)**.

---

## Phase 5: Prevent Future 90-Day SSL Renewal Errors
GitHub renews its Let's Encrypt certificate every 90 days via `/.well-known/acme-challenge/`. Create a Configuration Rule so Cloudflare does not interfere with renewals:

1. In your domain sidebar, go to **Rules** > **Settings** (or **Configuration Rules**) and click **Create rule**.
2. **Rule name:** `GitHub SSL Renewal`
3. **If incoming requests match:** Select **Custom filter expression** and set:
   * **Field:** `URI Path`
   * **Operator:** `starts with`
   * **Value:** `/.well-known/acme-challenge/`
4. **Then the settings are:** Toggle **Automatic HTTPS Rewrites** to **Off**.
5. Click **Deploy**.

---

## Phase 6: View Free Analytics & Verify
* **Traffic & Server Analytics (Automatic):** In your domain sidebar, click **Analytics** to monitor **Requests**, **Visitors**, **Performance**, **Security**, **Cache**, **Origin**, **DNS**, and **Rules**.
* **Human Page-View Analytics (Optional):** Go to the main page by clicking cloudflare icon. In search bar type `web analytics` and it will take you web analytics page. You can enable `https://yourdomain.com` for analytics.
* **Final Test:** Open an incognito browser window and verify that both `https://yourdomain.com` and `https://www.yourdomain.com` load your site with a valid HTTPS padlock.
