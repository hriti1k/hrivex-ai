# HRIVEX AI — Vercel edition (v3.3)

A public portfolio AI workspace: Node.js serverless API, Gemini, Supabase email/password authentication, optional Google sign-in (PKCE), animated responsive sign-in page, dark/light mode, image/PDF/text attachments, coding and thinking prompts, browser-local account-scoped chat history. Research mode is an overview from model knowledge, not live web search. There is no image generation or autonomous agent.

## 1. Free-tier accounts (owner only)

- Gemini: https://aistudio.google.com/apikey — create an API key for an eligible free-tier project. Select a currently available free-tier model; the default is `auto`, which tries a bounded list of Gemini Flash models. Do not enable paid billing if you want to avoid charges.
- Supabase: https://supabase.com/dashboard — create a free project. Find its Project URL and API keys. Use the **legacy anon and service_role JWT keys** (if available) for `SUPABASE_ANON_KEY` and `SUPABASE_SERVICE_KEY`. Service role is secret. This code also accepts new publishable/secret keys if Supabase supports them through the `apikey` header (see below).
- Vercel: https://vercel.com — use an eligible Hobby project for personal non-commercial portfolio use.
- GitHub: https://github.com — create a repository for this folder.

Provider quotas and free-tier eligibility can change. This is not unlimited AI and no actual hosting or API usage has been verified. Free Supabase email sending has restrictions/rate limits; public email verification may require configuring your own SMTP provider. Google login can avoid the email delivery dependency once configured. Keep verification enabled for public signups.

## 2. Supabase setup

1. Open SQL Editor, paste the entire `schema.sql`, click Run. This creates a global UTC-day quota which survives serverless instance restarts. Default 30 **total** AI requests/day shared by all users; each submitted chat counts once even if the provider fails; fallback may make several provider requests. This is not a billing guarantee or per-user limit. A single user can exhaust the quota. Configure provider limits as well.
2. Authentication > Providers / Sign In: enable Email. Keep email confirmation on for public deployment. For a public signup flow, verify SMTP delivery to external addresses; configure custom SMTP if needed.
3. Authentication > URL Configuration: set Site URL to `http://localhost:3000` for local testing. After deployment set it to your real Vercel production URL. Add `http://localhost:3000/` and the exact production URL with trailing `/` to Redirect URLs. Never allow unrelated URLs.
4. Optional Google login: create a Google OAuth web application in Google Cloud Console, set the authorized redirect URI to `https://YOUR_PROJECT_REF.supabase.co/auth/v1/callback`, and configure the client ID and secret under Supabase Authentication > Google provider. Configure its consent screen and publishing/test users as appropriate. Set `GOOGLE_LOGIN=true` in this project's environment only once the provider is working. Keep the Google client secret in Supabase, not GitHub. No Google configuration is needed for email login.

## 3. Run in VS Code (Windows PowerShell)

Extract ZIP, open the inner `hrivex` folder containing package.json. Use Node.js 22 LTS (local Node 24 also supports the APIs used here). In the terminal:

```powershell
npm install
Copy-Item .env.example .env
code .env
```

Edit **the .env file, not the terminal**. Replace placeholders with real values:

```dotenv
GEMINI_API_KEY=your_actual_gemini_key
GEMINI_MODEL=auto
OPENROUTER_API_KEY=your_optional_openrouter_key
SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co
SUPABASE_ANON_KEY=your_anon_key
SUPABASE_SERVICE_KEY=your_service_role_key
GOOGLE_LOGIN=false
DAILY_LIMIT=30
PORT=3000
```

Save (Ctrl+S), then:

```powershell
npm test
npm start
```

Open http://localhost:3000. Register, confirm your email if required, log in and send a test message. If PowerShell blocks npm, use `npm.cmd install` and `npm.cmd start`. Ctrl+C stops the server. Restart after editing .env.

## 4. Upload to GitHub

Create a new empty repo (do not add README from GitHub if using these commands). Inside the inner `hrivex` folder:

```powershell
git init
git add .
git status
git commit -m "HRIVEX AI Vercel edition"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

Before committing, confirm `.env` is not listed in staged files. `.gitignore` excludes .env, node_modules and .vercel. Never post private keys in GitHub, screenshots or chat. If any key is leaked, revoke/rotate it.

## 5. Deploy to Vercel

1. Dashboard > Add New > Project > Import your GitHub repository.
2. Framework preset: Other. Root Directory: folder containing package.json, vercel.json, api/ and public/. If repo starts with the inner folder, leave root default; otherwise choose `hrivex`.
3. Node.js: 22.x. Leave build command empty/default for this no-build project; output directory is `public` (already in vercel.json). API files in `api/` are Node serverless functions; do not use a static-only hosting service for the backend.
4. Add these **Environment Variables** in Vercel Project Settings (Production): `GEMINI_API_KEY`, `GEMINI_MODEL`, `OPENROUTER_API_KEY` (optional), `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_KEY`, `GOOGLE_LOGIN`, `DAILY_LIMIT`. Use the same actual values as in .env. No PORT setting is necessary on Vercel.
5. Deploy. If you change variables later, redeploy. Copy the assigned `*.vercel.app` URL. Set Supabase Site URL and Redirect URLs as described above.
6. Open the deployed URL in a private browser and test registration/login, chat, image/PDF upload, and logout. Share the production URL (not a protected preview deployment) with others. Visitors do not need their own API keys.

## Troubleshooting and limits

- AI not configured: check Vercel environment variables and redeploy.
- Database quota setup failed: run schema.sql and verify the server-side service role key.
- Gemini fallback: `GEMINI_MODEL=auto` tries a bounded list of Flash models on HTTP 404, 429, transient server errors or connection timeouts. A successful model is reused in the current process. A specific model name is also accepted and tried first before fallback (unless a model has already succeeded in the current process). Model listing does not prove free-tier generation access. If all fail, read the attempted model/status list and check AI Studio. Keep billing disabled.
- Quota reached: wait for UTC day reset or provider quota; do not enable paid billing by accident.
- Attachments: up to 5 files per message. JPG, PNG and WebP photos can be up to 20 MiB each before automatic browser-side compression. Large photos are resized and encoded as JPEG when needed. PDF/text files are not compressed. All attachments together must be at most 3 MiB after compression, before base64 (keeps requests under the Vercel payload limit). Use a separate message for larger PDFs or more files. Only supported formats; no cloud attachment storage. Attachment bytes are sent to Gemini or a selected OpenRouter provider only for that turn, not stored or resent in chat history.
- Chat history is browser-local, separated by account ID, not synchronized across devices. Do not use shared browsers for sensitive conversations. Gemini and OpenRouter (including its selected free model provider) may process submitted content under their respective terms. Avoid sensitive data.
- Thinking mode is a prompt mode, not a guarantee of correctness. Live research and verified citations are not implemented.
- Google login is optional and disabled by default. Live Supabase, Gemini and Vercel deployment require owner credentials. Offline tests mock those services; they do not prove a live deployment works.

## 6. OpenRouter free backup (optional)

Get a key from https://openrouter.ai/keys. Do not buy credits or enable auto top-up. Add `OPENROUTER_API_KEY` to the existing .env file (do not overwrite your existing secrets), save and restart. Also add the variable on Vercel and redeploy. Gemini stays primary; on availability, quota, connection or provider errors, the backend checks the OpenRouter model catalog for explicitly zero-priced `:free` models with suitable input/output modalities. It sends an explicit model and zero-price provider caps; paid fallbacks and plugins are disabled. Free routing and model availability can change. Text/code and text files work when a suitable free model is available. Images require a compatible zero-priced vision model. PDFs remain Gemini-only; no paid PDF parsing is enabled. No retries on a returned content refusal. The existing daily site quota is charged once per submitted message, including failed messages. Existing photo compression, account data and login are unchanged.

For an existing v3.2 installation, replace only server.js and public/index.html (optionally test/server.test.js for updated tests); add the new environment variable manually. No SQL changes or new dependencies. Live API access and provider billing rules have not been verified.
