# Chat88

A responsive HTML/CSS/JavaScript chat website. It uses Supabase for accounts, friend lookup by email, message storage, and realtime delivery.

## Make it live

1. Create a project at https://supabase.com (free tier is enough to start).
2. In the Supabase dashboard, open **SQL Editor**, create a query, paste all of `setup.sql`, and run it.
3. Open **Project Settings → API**. Copy the Project URL and the `anon` / publishable key.
4. Open `index.html` and replace:
   - `PASTE_YOUR_SUPABASE_PROJECT_URL`
   - `PASTE_YOUR_SUPABASE_ANON_KEY`
5. Publish the folder with GitHub Pages, Netlify, or Vercel. `index.html` and `setup.sql` are included.

## How messaging works

- Each friend must create a Chat88 account using their email address.
- Tap **New message**, enter their registered email, and Chat88 creates a conversation.
- Messages are delivered live inside Chat88 on the recipient's signed-in devices.

**Important:** A website cannot place messages directly into someone's phone SMS/iMessage/Messages inbox just because you know their email. That requires a separate SMS/email delivery service and recipient consent. This starter app sends Chat88-to-Chat88 messages, not SMS or email.

## Before inviting people

This is a starter app. For a public launch, add email verification, abuse reporting/blocking, rate limits, account recovery, and stronger privacy controls. Keep the Supabase `anon` key in the browser only; never put a `service_role` key in frontend code.
