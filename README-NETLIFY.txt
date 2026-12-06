CHAT88 — NETLIFY SETUP

FILES
- index.html: the website
- setup.sql: database setup/migration for Supabase
- netlify.toml: Netlify publishing/security headers

1) SUPABASE DATABASE
Open your Supabase project: https://pcwskjxftzztiysgzrif.supabase.co
Open SQL Editor > New query. Paste all of setup.sql and click Run.
This creates/migrates profiles, private phone storage, friend requests, friendships and messages.

2) PUBLISH WITH NETLIFY
Go to https://app.netlify.com/ and sign in.
Choose Add new site > Deploy manually (or drag and drop).
Upload the unzipped Chat88-Netlify folder containing index.html and netlify.toml.
Netlify will assign a site URL ending in .netlify.app. You can change the site name in Site configuration > Change site name.

3) UPDATE SUPABASE AUTH URLS (IMPORTANT)
In Supabase: Authentication > URL Configuration.
Set Site URL to your new Netlify URL, for example https://YOUR-SITE-NAME.netlify.app
Add that same URL to Redirect URLs. Keep the trailing slash if Netlify shows it for your site.
If you use Google/Microsoft/Discord/Apple sign-in, each provider must also be configured in Supabase Authentication > Providers. Their OAuth callback remains:
https://pcwskjxftzztiysgzrif.supabase.co/auth/v1/callback

FEATURES
- Register with display name, email, password, optional phone number.
- Phone numbers are stored in a private table and are not returned in public friend search.
- Search for people by exact email or matching display name.
- Send, accept and decline friend requests.
- Chat with accepted friends; messages update in realtime.

NOTE
Phone number is profile/contact information only in this version. SMS verification and SMS messaging require a separate SMS provider and setup.
