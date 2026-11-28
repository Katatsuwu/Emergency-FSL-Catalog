# Emergency FSL Shared Catalog

A responsive, image-first catalog for collecting Filipino Sign Language (FSL) references used in emergency communication. Selecting an entry opens a large image view with its meaning, context, region or variety, source, and collection notes. Contributors can add entries with an image; updates appear live for everyone using the catalog.

## Publish with GitHub Pages

In **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. The site is served from `index.html`.

## Shared database setup

The catalog uses the Supabase project configuration already included in `vote-config.js`. The project is **Technoblade Idea Catalog Voting** (`wbvtonznefmvliyuvomb`). This setup is scoped to that project; do not run it in Cardinal Queue or another Supabase project.

1. In Supabase **Authentication → Sign In / Providers**, enable **Anonymous Sign-Ins**.
2. Open **SQL Editor** in the Technoblade project and run [supabase/votes.sql](supabase/votes.sql). It removes the old `votes` table and its vote data, then creates the `fsl_items` table, image bucket, access policies, and live updates.
3. Wait for GitHub Pages to deploy, then refresh the catalog.

People using the same deployed URL share entries and uploaded images. Each browser gets an anonymous contributor identity. A contributor can delete their own entries from that browser; anonymous identity is not shared across devices.

## Entry fields

Each record includes the sign or phrase, category, meaning or gloss, context, region or variety, image, source title and URL, collection notes, and verification status. New records start as **unverified**; verify their source and regional context before treating a sign as an authoritative emergency message.

Uploads accept PNG, JPEG, WebP, and GIF images up to 12 MB. Images are stored in the public `fsl-images` bucket so catalog visitors can view them. Do not upload images without permission to collect and share them.

## Technology

Plain HTML, CSS, and JavaScript with Supabase JS loaded from a CDN. No build step is required.
