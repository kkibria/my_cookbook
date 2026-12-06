---
title: Setting up for `Cloudflare` deployment
---


# {{ page.title }}

## Cloudflare Hosting

You can host your site in Cloudflare if necessary as github pages doesn't allow business use. 

## Install wrangler

```
cat > wrangler.jsonc <<'EOF'
{
  "name": "brushalchemy",
  "compatibility_date": "2026-12-05",
  "assets": {
    "directory": "./dist"
  }
}
EOF

npm install -D wrangler

```

## Cloudflare Login 

```
npx wrangler login
npx wrangler whoami
```

## Check the size of the site, must be less than 25M

```
ls -lah dist
du -sh dist
find dist -type f -size +25M
```


## Publish to worker

```
npx wrangler deploy
npx wrangler deployments list --name brushalchemy
```

The deployment will print a url like,
`https://brushalchemy.<user-name>.workers.dev`

## Connect to the custom domain

Now go to `workers & pages` in cloudflare and view deployments for the worker site.

Here click `overview`. Add a second domain which is the custom domain, `brushalchemy.com` on top there are switches for preview and initial `workers.dev`
domain. Turn them off!

Now the worker is connected to the custom domain.



## Deployment on updates
Once set,
```
npm run build && npx wrangler deploy
```
will build and push.