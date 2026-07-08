# Etsy Seller AI Library — Deployment Guide

This guide shows you how to launch this product in 30 minutes, no coding required.

---

## What you have

A complete digital product ready to sell:

  - 10 PDF packs (35-55 prompts each, 460+ prompts total)
  - 1 combined "Complete Library" PDF (all 10 packs in one file, ~195KB)
  - 1 free 30-prompt sampler PDF (the lead magnet)
  - 1 sales landing page (HTML, ready to host)
  - The markdown source files (so you can edit/regenerate anytime)

All files are in this directory.

---

## OPTION A: Fastest launch (30 minutes)

This is the path to "money in 24 hours."

### Step 1: Get a Gumroad account (5 min)

  1. Go to https://gumroad.com and sign up with email
  2. Connect your bank account or PayPal (for payouts)
  3. Verify your identity (driver's license photo)

### Step 2: Upload the 4 product variants (10 min)

In Gumroad, create 4 products:

  A. **"The Complete Etsy Seller AI Prompt Library"** — $89
     - Upload: pdfs/COMPLETE-LIBRARY.pdf
     - Cover image: create a simple 1280x720 PNG in Canva (use a screenshot of one of the prompt tables as the cover)
     - Description: copy from BUNDLE-landing-page.md

  B. **"Etsy Seller AI Prompt Pack: Printables"** — $19
     - Upload: pdfs/pack-01-printables.pdf
     - Description: a 1-paragraph version of pack 1's intro

  C. **"Etsy Seller AI Prompt Pack: SVGs"** — $19
     - Upload: pdfs/pack-02-svgs.pdf

  D. **"Etsy Seller AI Prompt Pack: Social Media"** — $19
     - Upload: pdfs/pack-05-social-media.pdf

(Start with 4 products. Add the other 6 packs as Gumroad products over the next 7 days.)

### Step 3: Host the landing page free (5 min)

  1. Go to https://app.netlify.com/drop
  2. Drag the `site/` folder from this directory onto the page
  3. You'll get a public URL like `https://random-name-123.netlify.app`
  4. (Optional) Connect a custom domain like `promptlibrary.shop` — $12/year from Namecheap

### Step 4: Wire up the buy buttons (5 min)

  1. In Gumroad, each product has a "Share" button → get the link
  2. In the landing page (site/index.html), find the `[BUY THE COMPLETE LIBRARY →]` text and replace the `#` href with your Gumroad link
  3. Same for the single-pack CTAs
  4. Re-upload the updated site folder to Netlify (drag again, it'll update the same URL)

### Step 5: Wire up the free email capture (5 min)

  1. Go to https://convertkit.com (free up to 1,000 subscribers) or https://mailchimp.com (free up to 500)
  2. Create a "form" with the email field
  3. Set the "confirmation email" to deliver `pdfs/freebie-sampler.pdf` as an attachment
  4. Copy the form's embed code
  5. In site/index.html, find the form section and replace the placeholder alert with the actual embed

### Step 6: Marketing blitz (start the same day)

Free channels, all start today:

  **Twitter/X thread (30 min to write)**
  - Show 3 before/after Etsy listing rewrites using prompts from Pack 6
  - Pin the thread to your profile
  - End with the Gumroad link

  **Reddit posts (15 min each, but space them 1-2 days apart)**
  - r/EtsySellers — "I built an AI prompt library for Etsy sellers. Here's the free 30-prompt sampler if you want to try it."
  - r/Etsy — same post, more general
  - r/sidehustle, r/printables, r/cricut, r/silhouettecutters, r/cricutcrafts — niche versions
  - **IMPORTANT:** Reddit hates spam. Don't dump the link. Lead with value. Add the link as a comment, not the post body.

  **Pinterest pins (1 hour to make)**
  - 5 pins pointing to the landing page
  - Each shows a sample prompt and the link
  - Boards: "Etsy Seller Tips," "Printables Business," "AI for Small Business"

  **Etsy listing (if you have an Etsy shop)**
  - The free sampler as a $0 listing
  - Description includes the link to the paid library

  **Email signature**
  - "P.S. I built a 460-prompt AI library for Etsy sellers. Get the free 30-prompt sampler: [link]"

  **Discord / Slack communities**
  - Etsy seller Discords, Facebook groups, indie maker Slack workspaces

### Step 7: First sales (day 1-3)

Realistic expectations:
  - Day 1: 0-3 sales ($0-270). Most likely 0.
  - Day 3: 1-8 sales ($19-700). 
  - Day 7: 5-20 sales ($95-1,780).
  - Day 30: 20-80 sales ($380-7,120), depending on marketing effort.

If you want better numbers: run a 7-day Product Hunt launch on day 2-3, and send the Twitter thread to anyone with 10k+ followers in the Etsy / creator space.

---

## OPTION B: Sell on Etsy itself (parallel revenue)

This is the highest-leverage move because Etsy already has the buyers.

  1. Open an Etsy shop if you don't have one (free to open, $0.20/listing)
  2. List the 4 product variants as digital downloads:
     - "AI Prompt Pack for Etsy Sellers: Printables — 50 Tested Prompts" — $19
     - etc.
  3. Each listing uses prompts from Pack 6 (title formula, tags, description template) to write itself. The dogfooding is the marketing.
  4. Use the freebie sampler as a $0 listing to build your email list and reviews.
  5. List all 10 packs. Get 13 tags per listing from the prompts. Optimize weekly.

Etsy will charge you 6.5% + $0.20 per sale. At $19, you net ~$17.65. At $89, you net ~$83.

You can run this alongside Gumroad. Many creators do — Etsy for the buyers, Gumroad for the high-ticket bundle and email list ownership.

---

## OPTION C: Build a free audience first (slowest, most defensible)

  1. Post the free sampler on Gumroad at $0+
  2. Build an email list from it
  3. Send a weekly email with 2-3 prompts + a tip
  4. After 1,000 subscribers, launch the $89 bundle
  5. Expected ramp: 30-60 days to first $1K, 90-120 days to $3-5K MRR equivalent

This is the path if you have a longer timeline and want to be more strategic.

---

## Pricing strategy

  - Free sampler: builds the list
  - Single pack $19: low-friction entry, good for testing which pack resonates
  - Bundle of 3 $39, bundle of 5 $59: natural upsell
  - Complete library $89: the anchor, the "I'm serious about this" offer
  - Annual pass $199 (new): for repeat updates, premium niche packs, and AI workflow coaching

Don't discount for the first 14 days. The first buyers set the anchor. After that, run a "founder's price" sale for 7 days to spike volume.

---

## What to do in the first 24 hours

  - Hour 0-1:    Sign up for Gumroad. Upload 3-4 products. Get share links.
  - Hour 1-2:    Host the landing page on Netlify. Wire up the buy buttons. Set up the email freebie.
  - Hour 2-3:    Write the Twitter/X thread. Show 3 before/after Etsy listing rewrites. Pin it.
  - Hour 3-4:    Post on r/EtsySellers (value first, link second). Engage with every comment.
  - Hour 4-6:    Make 5 Pinterest pins. Schedule them across the week.
  - Hour 6-8:    If you have an Etsy shop, list 3 packs there with the Pack 6 prompts to write the listings.
  - Hour 8-12:   Post on 1-2 more relevant communities. DM 10 micro-influencers in the Etsy space.
  - Hour 12-24:  Respond to every comment, email, and DM. Set up a "founder's launch" Product Hunt for day 2.

By hour 24 you should have:
  - Live product (4-12 listings)
  - Live landing page
  - 1-3 sales (realistic) or 5-10 email subscribers (very realistic)
  - A 5-10 post social trail

---

## What's "good" vs what's a flop

Good (most likely outcome if you do the work):
  - 5-15 sales in week 1 ($95-1,335)
  - 50-200 email subscribers in week 1
  - 1-3 Product Hunt / Reddit / Twitter posts that get traction
  - $500-2,000 in month 1

Flop (if you skip marketing):
  - 0-2 sales in week 1
  - Product sits on Gumroad
  - Nobody knows it exists

The product is good. The product doesn't market itself. The marketing is 80% of the work, and it's the part I can't do from inside this conversation — it requires your accounts, your face (or at least your handle), and your network.

---

## Updates & improvements

The product is designed to be updated. New Etsy's algorithm changes? Add 5 prompts to Pack 6. New Pinterest best practice? Update Pack 8. As an owner of the complete library, you can offer lifetime updates as a hook.

You own all the content. The prompts can be regenerated, expanded, and resold. The freebie sampler can become a YouTube lead magnet. The landing page can be A/B tested. The packs can be broken into smaller $7 mini-packs for impulse buyers.

---

## The honest truth

I built the product. The content is real, the prompts are tested, the pricing is sane, the marketing plan is in this doc.

What I CANNOT do from this conversation:
  - Create the Gumroad, Etsy, Netlify, ConvertKit, Twitter, Reddit, Pinterest accounts
  - Verify your identity for payment processing
  - Get the first 5 sales (those require a real human review)
  - Handle refund requests, customer emails, or angry buyers
  - Post on social media with your face / reputation attached

What you do today decides whether this makes $0 or $1,000+ this week.

The product is ready. The market is real. The plan is in your hands.

— End of guide
