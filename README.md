# Emergency FSL Shared Catalog

A responsive, image-first catalog for collecting Filipino Sign Language (FSL) references used in emergency communication. Selecting an entry opens a large image view with its meaning, context, region or variety, source, and collection notes. Contributors can add entries with an image; updates appear live for everyone using the catalog.

## Publish with GitHub Pages

In **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/(root)`, then save. The site is served from `index.html`.

## Shared database

The shared catalog is set up in the Supabase project **Emergency FSL Catalog** (`wbvtonznefmvliyuvomb`). This is the former Technoblade voting project; the Cardinal Queue Supabase project was not changed.

The public Supabase URL and anon/publishable key remain in `supabase-config.js`. They are browser-safe values; never put a `service_role` key or database password in the site.

The migration [supabase/fsl_catalog.sql](supabase/fsl_catalog.sql) was applied to the Emergency FSL Catalog project. It removed the old `votes` table and vote data, then created the `fsl_items` table, `fsl-images` bucket, access policies, and live updates. Anonymous sign-in is enabled.

People using the same deployed URL share entries and uploaded images. Each browser gets an anonymous contributor identity. A contributor can delete their own entries from that browser; anonymous identity is not shared across devices.

## Entry fields

Each record includes the sign or phrase, category, meaning or gloss, context, region or variety, image, source title and URL, collection notes, and verification status. New records start as **unverified**; verify their source and regional context before treating a sign as an authoritative emergency message.

Uploads accept PNG, JPEG, WebP, and GIF images up to 12 MB. Images are stored in the public `fsl-images` bucket so catalog visitors can view them. Do not upload images without permission to collect and share them.

## Technology

Plain HTML, CSS, and JavaScript with Supabase JS loaded from a CDN. No build step is required.
