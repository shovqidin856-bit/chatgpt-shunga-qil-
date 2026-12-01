QURILMA — refreshed responsive marketplace prototype

WHAT IS INCLUDED
- Redesigned responsive interface for desktop and mobile.
- Supabase project URL and browser-safe Publishable key configured in index.html.
- Username/password authentication UI using Supabase Auth.
- Supabase profile table/trigger SQL in supabase/schema.sql.

RUN LOCALLY
1. Extract this ZIP.
2. Open the qurilma_marketplace folder in VS Code.
3. Run index.html using Live Server (or another local static server).
4. In Supabase > Authentication > Providers > Email, keep Email enabled and turn OFF Confirm email for this prototype's username-alias login.
5. Run supabase/schema.sql in Supabase SQL Editor if it has not already been run.

IMPORTANT CURRENT LIMITATIONS
- Supabase currently handles authentication and profiles only.
- Listing creation, favorites, and chat are still browser-local demo features. They are not shared across users/devices.
- The sample listings are demo data. A production launch still needs shared listings tables, RLS policies, image storage, favorites, and realtime chat.
- Username aliases cannot receive password-reset emails. Add verified phone/email recovery before public launch.

DEPLOY TO RENDER
- Create a NEW GitHub repository for QURILMA (do not use the unrelated uzbek-phone repository).
- Upload the contents of the qurilma_marketplace folder to the repository root so index.html is at the root.
- In Render, create a new Static Site connected to that new repository.
- Build Command: leave blank. Publish Directory: .
- After deployment, set the deployed URL in Supabase Auth > URL Configuration if needed.

SECURITY
- The Publishable key is intended for browser use.
- Never put a Supabase secret/service_role key in index.html or any frontend code.
- Rotate any secret key that was previously shared in a chat.
