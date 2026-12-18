# ChessPulse — Free Deployment Guide (GitHub + Netlify / Cloudflare Pages)

## Option A: GitHub + Netlify (Recommended Free Plan)
1. Create a new GitHub repository (e.g., `chesspulse`) and upload all files from this folder (`index.html`, `manifest.json`, `sw.js`, `_redirects`, `vercel.json`).
2. Go to https://app.netlify.com -> **Add new site** -> **Import an existing project** -> select your GitHub repo -> leave Build command blank & Publish directory as `.` -> **Deploy site**.
   *(Or for an instant 10-second deploy without GitHub, drag-and-drop this unzipped folder onto https://app.netlify.com/drop)*
3. Copy your live HTTPS URL (e.g., `https://chesspulse.netlify.app`).

## Option B: Cloudflare Pages (Unlimited Free Bandwidth)
1. Go to https://dash.cloudflare.com -> **Workers & Pages** -> **Create** -> **Pages** -> **Connect to Git** -> select your GitHub repo -> Deploy (no build command needed).

## Connect Your Live URL to Supabase (Fixes Email Confirmation Link)
1. Open your Supabase Dashboard -> **Authentication -> URL Configuration**.
2. Set **Site URL** to your live HTTPS URL (e.g., `https://chesspulse.netlify.app`).
3. Under **Redirect URLs**, add `https://chesspulse.netlify.app/**` and click **Save**.
4. Open **SQL Editor -> New query**, paste `supabase-schema.sql`, and click **Run**.
