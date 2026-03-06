# ISB - Institute of Sustainable Biodiversity

Static website for [isb.eco](https://www.isb.eco), migrated from Wix to Vercel.

## Quick Start

### 1. Download Images

The images are not included in this repository (they're hosted on Wix's CDN). Run the download script first:

```bash
chmod +x download-images.sh
./download-images.sh
```

This downloads all ~20 images into the `images/` directory.

### 2. Preview Locally

Open `index.html` in your browser, or use a local server:

```bash
# Using Python
python3 -m http.server 8000

# Using Node
npx serve .
```

Then visit http://localhost:8000

### 3. Set Up Contact Form

1. Go to [formspree.io](https://formspree.io) and create a free account
2. Create a new form pointing to `info@isb.eco`
3. Copy the form ID (looks like `xyzabcde`)
4. In `contact.html`, replace `YOUR_FORM_ID` in the form action URL

### 4. Deploy to Vercel

```bash
# Install Vercel CLI (if not already installed)
npm install -g vercel

# Deploy
vercel

# Or connect via GitHub:
# 1. Push this repo to GitHub
# 2. Go to vercel.com → New Project → Import from GitHub
# 3. Vercel auto-detects it as a static site and deploys
```

### 5. Connect Custom Domain

In Vercel Dashboard → Project Settings → Domains:
- Add `isb.eco` and `www.isb.eco`
- Update DNS at GoDaddy:
  - **Option A (recommended):** Change nameservers to `ns1.vercel-dns.com` and `ns2.vercel-dns.com`
  - **Option B:** Add A record `76.76.21.21` + CNAME `www` → `cname.vercel-dns.com`

### 6. Cancel Wix

Once the site is live on Vercel, cancel the Wix premium subscription.

## Project Structure

```
isb-website/
├── index.html          ← Home page
├── about-us.html       ← About Us page
├── biospheres.html     ← Biospheres page
├── contact.html        ← Contact page
├── vercel.json         ← Vercel routing config (clean URLs)
├── css/
│   └── styles.css      ← All styles
├── js/
│   └── main.js         ← Navigation, animations, form handler
├── images/             ← Downloaded from Wix CDN (run download-images.sh)
└── download-images.sh  ← Script to fetch all images
```

## Tech Stack

- Pure HTML/CSS/JS (no framework, no build step)
- Google Fonts: Playfair Display + Lato
- Scroll animations via Intersection Observer API
- Contact form via Formspree
- Deployed on Vercel (Hobby plan - free)

## Notes

- The `vercel.json` enables clean URLs (e.g., `/about-us` instead of `/about-us.html`)
- Images are cached for 1 year via Vercel headers
- All pages are fully responsive (mobile, tablet, desktop)
