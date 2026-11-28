# Emergency FSL shared catalog setup

This setup applies only to the Supabase project **Technoblade Idea Catalog Voting** (`wbvtonznefmvliyuvomb`), which is configured in `vote-config.js). Do not run it in Cardinal Queue or another Supabase project.

1. Enable **Authentication → Sign In / Providers → Anonymous Sign-Ins**.
2. In this same project, open **SQL Editor** and run [supabase/votes.sql](supabase/votes.sql). It deletes the legacy `votes` table/data and creates the FSL catalog table, public image bucket, access rules, and realtime publication.
3. Refresh the GitHub Pages site after SQL completes.

Entries and uploaded images are shared through this project. Each browser has its own anonymous identity; entries can be removed by the browser that added them. The public anon/publishable key in `vote-config.js` is intended for browser use. Never put a `service_role` key or database password in the site.
