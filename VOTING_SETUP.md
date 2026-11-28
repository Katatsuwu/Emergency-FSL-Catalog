# Emergency FSL shared catalog setup

The site uses Supabase for shared entries, image storage, and live refresh.

1. Keep the existing public Supabase project URL and anon/publishable key in `vote-config.js`. These values are safe to expose in a browser. Never put a `service_role` key or database password in the website.
2. In Supabase **Authentication → Sign In / Providers**, enable **Anonymous Sign-Ins**.
3. In **SQL Editor**, run [supabase/votes.sql](supabase/votes.sql). It creates the `fsl_items` table, the public image bucket, access rules, and realtime publication.
4. Refresh the GitHub Pages site after the SQL finishes.

Entries and images are shared through that Supabase project. Each browser has its own anonymous identity; entries are removable from the browser that added them. The schema leaves the old `votes` table in place and no longer uses it.
