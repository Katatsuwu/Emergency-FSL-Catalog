# Emergency FSL Shared Catalog

A responsive, image-first catalog for collecting Filipino Sign Language (FSL) references used in emergency communication. Selecting an entry opens a large image view with its meaning, context, region or variety, source, and collection notes. Contributors can add entries with an image; updates appear live for everyone using the catalog.

## Publish with GitHub Pages

In **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. The site is served from `index.html`.

## Shared database setup

The catalog uses the existing Supabase project configuration in `vote-config.js` (the URL and anon/publishable key are public browser values; never place a service-role key there).

1. In Supabase, enable **Authentication → Sign In / Providers → Anonymous Sign-Ins**.
2. Open **SQL Editor** and run [supabase/votes.sql](supabase/votes.sql). This creates the `fsl_items` table, image bucket, access policies, and live updates. It leaves the old `votes` table untouched.
3. Wait for GitHub Pages to deploy, then refresh the catalog.

People using the same deployed URL share entries and uploaded images. Each browser gets an anonymous contributor identity. A contributor can delete their own entries from that browser; anonymous identity is not shared across devices.

## Entry fields

Each record includes the sign or phrase, category, meaning or gloss, context, region or variety, image, source title and URL, collection notes, and verification status. New records start as **unverified**; verify their source and regional context before treating a sign as an authoritative emergency message.

Uploads accept PNG, JPEG, WebP, and GIF images up to 12 MB. Images are stored in the public `fsl-images` bucket so catalog visitors can view them. Do not upload images without permission to collect and share them.

## Technology

Plain HTML, CSS, and JavaScript with Supabase JS loaded from a CDN. No build step is required.
