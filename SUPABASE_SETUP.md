# Emergency FSL shared catalog setup

The shared catalog uses the Supabase project **Emergency FSL Catalog** (`wbvtonznefmvliyuvomb`), previously named Technoblade Idea Catalog Voting. The Cardinal Queue project was not touched.

The setup in [supabase/fsl_catalog.sql](supabase/fsl_catalog.sql) has been applied. It deletes the legacy `votes` table/data and creates the FSL catalog table, public image bucket, access rules, and realtime publication. Anonymous sign-ins were already enabled.

Entries and uploaded images are shared through this project. Each browser has its own anonymous identity; entries can be removed by the browser that added them. The public anon/publishable key in `supabase-config.js` is intended for browser use. Never put a `service_role` key or database password in the site.
