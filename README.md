# Echo

Echo is a voice-first personal operations assistant. You record or type a note, Echo stores the transcript, streams updates to your inbox, and can play the note back or email it through Brevo.

This repository is a Flutter web client plus a Serverpod backend. The generated Serverpod client is the only way the Flutter app talks to the backend.

The default deployment target uses free-tier hosting. Echo is **not** guaranteed to stay free forever: every provider below has quotas, and some require a billing account even when usage stays inside the free allowance.

## What works in the MVP

- Email sign-up and sign-in with Serverpod's built-in email identity provider
- Hold-to-record with browser speech recognition, plus a typed-note fallback
- Real-time note create and delete events scoped to the signed-in user
- Inbox with transcript sheet, playback, and swipe-to-delete
- Fish Audio `s3-pro-free` text-to-speech when a token is configured
- Browser speech synthesis when Fish Audio is missing, rate-limited, or unavailable
- Honest voice-cloning demo stub (`demo-echo-voice`)
- Server-side Brevo email for auth codes and note delivery, with the API key kept off Flutter

## Versions

Verified locally with:

- Flutter 3.50.4
- Dart 3.14.4
- Serverpod CLI 4.2.0

The generated project also accepts Dart `^3.12.2` and Flutter `^3.44.4`.

## Local setup

Install Flutter, Dart, and the Serverpod CLI, then from the repository root:

```bash
dart pub get
cd server
serverpod generate
dart bin/main.dart --mode development --apply-migrations
```

`serverpod run` and `serverpod start` also work for local development. This machine uses ports **8180** (API) and **8181** (Insights) because 8080 is already taken.

In a second terminal:

```bash
cd flutter
flutter run -d chrome
```

The Flutter app reads `flutter/assets/config.json`, which points at `http://localhost:8180/`.

On Windows, Flutter plugins need Developer Mode so the SDK can create symlinks. If sign-up fails with a missing `serverpod_argon2.dll`, Windows cleaned Dart's native-asset temp folder. Run `dart pub get` from the repository root and restart the server.

### Local authentication codes

Development always prints the verification code on the Serverpod log line that starts with `[EmailIDP]`. If `brevoApiKey` and `brevoSenderEmail` are set, the same code is also sent through Brevo.

## Environment configuration

Copy `server/config/passwords.yaml.example` to `server/config/passwords.yaml` and replace the placeholders. That file is gitignored. You can also set the same secrets as environment variables.

| Secret | Example variable | Purpose |
| --- | --- | --- |
| Fish Audio API token | `SERVERPOD_PASSWORD_fishAudioApiToken` | Free `s3-pro-free` TTS |
| Brevo API key | `SERVERPOD_PASSWORD_brevoApiKey` | Free transactional email |
| Brevo sender email | `SERVERPOD_PASSWORD_brevoSenderEmail` | Verified From address |
| Neon / Postgres password | `SERVERPOD_PASSWORD_database` | Production database |
| JWT and service secrets | `SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey` | Serverpod auth |

Placeholder examples, never real credentials:

```yaml
shared:
  fishAudioApiToken: 'YOUR_FISH_AUDIO_TOKEN'
  brevoApiKey: 'YOUR_BREVO_API_KEY'
  brevoSenderEmail: 'you@example.com'
  brevoSenderName: 'Echo'
```

Frontend and backend URLs:

- Local Flutter: `http://localhost:8090` or the port printed by `flutter run`
- Local API: `http://localhost:8180/`
- Production Flutter: `https://echo.pages.dev` or your Cloudflare Pages domain
- Production API: `https://echo-api.example.com/`

Build the web app against a deployed backend with:

```bash
flutter build web --release --base-href / --dart-define=SERVER_URL=https://echo-api.example.com/
```

See `.env.example` for the full production variable list.

## Fish Audio

Echo calls `POST https://api.fish.audio/v1/tts` with header `model: s3-pro-free`. A typo such as `s3-pro` would bill the paid model, so the server hard-codes the free model and never falls back to a paid one.

The free model has **no guaranteed latency or uptime**. Fair-use and concurrency limits apply. If the token is missing, the request is rate-limited, or the API fails, Echo returns a browser speech-synthesis fallback.

Voice cloning is a callable demo. The endpoint stores `demo-echo-voice` and labels it as **not** a real clone. A future free Fish Audio cloning route, or a local open-source model such as OpenVoice or Coqui XTTS, can replace the stub later. Those models are optional and are not deployment dependencies.

## Brevo email

Echo sends mail from the Serverpod server through Brevo's free cloud API. There is no local SMTP server, Gmail app password, or workflow runner to install.

1. Create a free Brevo account at [https://www.brevo.com/](https://www.brevo.com/). No credit card is required.
2. Verify a sender address in Brevo. Use that address as `brevoSenderEmail`.
3. Create an API key at [https://app.brevo.com/settings/keys/api](https://app.brevo.com/settings/keys/api).
4. Put `brevoApiKey`, `brevoSenderEmail`, and optional `brevoSenderName` in `server/config/passwords.yaml` or the matching `SERVERPOD_PASSWORD_*` variables.
5. In Echo Settings, use **Email a note with Brevo**. The server emails the signed-in user's address, or `brevoNoteRecipient` if you set that override.

The free plan allows **300 emails per day** after Brevo approves sending. Echo never upgrades the account or switches to a paid plan. If the key is missing, the daily quota is reached, or Brevo rejects the sender, the rest of the app keeps working and Settings shows the error.

Never commit the Brevo API key or Fish Audio token. Flutter never receives those values.

## Tests

```bash
cd server
dart test
```

The suite covers title generation, note creation, ownership checks, deletion, real-time events, TTS fallback, missing Brevo configuration, and the cloning demo stub.

## Free-tier deployment

Do not enable paid plans, billing upgrades, or Serverpod Cloud unless you choose to pay.

### Billing and quota check (January 2027)

| Provider | Free usage | Billing account | What happens at the limit |
| --- | --- | --- | --- |
| Google Cloud Run | 2 million requests, 180,000 vCPU-seconds, 360,000 GiB-seconds, 1 GiB North America egress per month on request-based billing | **Required**, even for free-tier usage | Usage above the free tier is billed if the account is a paid billing account |
| Neon Free Postgres | 100 CU-hours, 1 GB storage, 5 GB egress per project per month; compute scales to zero after 5 minutes | Not required for the free plan | Compute suspends or writes fail; Neon does not bill overages on Free |
| Cloudflare Pages Free | 500 builds/month, 20,000 files, 25 MiB per file; static requests are free | Not required | Builds or uploads fail until the next window or a plan change |
| Fish Audio `s3-pro-free` | $0 under fair-use limits | A Fish Audio account and API key | Rate limits or failed requests; Echo falls back to browser TTS |
| Brevo Free | 300 emails per day; transactional API included | Not required | Further sends are rejected until the next day; Echo does not upgrade the plan |

**Cloud Run requires a Google Cloud billing account before you can deploy, even if you stay inside the free allowance.** If you do not want to attach billing, keep Echo on localhost or another free host that can run the Serverpod container. This project does not enable billing for you.

Set Cloud Run max instances, request-based billing, and a budget alert before the first deploy. Set Neon to the Free plan and do not upgrade. Use Cloudflare Pages Free and do not add paid Workers plans.

Cloud Run scales to zero. When that happens, open WebSocket streams disconnect and the next request cold-starts. Neon also scales to zero after 5 minutes, so the first query after idle can be slow.

### Flutter web on Cloudflare Pages

```bash
cd flutter
flutter build web --release --base-href / --dart-define=SERVER_URL=https://YOUR-CLOUD-RUN-URL/
```

Deploy `flutter/build/web` to Cloudflare Pages. `flutter/web/_redirects` sends unknown paths to `index.html` so the app is served at `/`.

Cloudflare Pages gives the site HTTPS automatically.

### Neon

1. Create a Neon Free project and database named `echo`.
2. Copy the host, database, user, and password.
3. Set `SERVERPOD_DATABASE_HOST`, `SERVERPOD_DATABASE_NAME`, `SERVERPOD_DATABASE_USER`, `SERVERPOD_DATABASE_REQUIRE_SSL=true`, and `SERVERPOD_PASSWORD_database`.
4. Keep `config/production.yaml` free of real passwords.

### Serverpod container on Cloud Run

From the repository root:

```bash
docker build -f server/Dockerfile -t echo-server .
```

Push the image to Artifact Registry, then deploy only after you have accepted Cloud Run's billing-account requirement:

```bash
gcloud run deploy echo-api \
  --image REGION-docker.pkg.dev/PROJECT/REPO/echo-server \
  --port 8080 \
  --allow-unauthenticated \
  --timeout 3600 \
  --max-instances 2 \
  --set-env-vars SERVERPOD_DATABASE_HOST=YOUR_NEON_HOST,SERVERPOD_DATABASE_NAME=echo,SERVERPOD_DATABASE_USER=echo,SERVERPOD_DATABASE_REQUIRE_SSL=true,SERVERPOD_API_SERVER_PUBLIC_HOST=YOUR-CLOUD-RUN-HOST,SERVERPOD_API_SERVER_PUBLIC_SCHEME=https,SERVERPOD_API_SERVER_PUBLIC_PORT=443,SERVERPOD_APPLY_MIGRATIONS=true,SERVERPOD_ALLOWED_ORIGINS=https://YOUR-PAGES-DOMAIN
```

Pass secrets with Secret Manager or `--set-secrets`. Do not put them in the image. `.dockerignore` excludes `server/config/passwords.yaml`.

Cloud Run terminates HTTPS. Set `--timeout 3600` so note streams can stay open. After deploy, open the Flutter site, create a note, and confirm the inbox updates without a refresh.

Public URLs are whatever Cloudflare Pages and Cloud Run assign. Put the Cloud Run URL into the Flutter `SERVER_URL` build define.

### Brevo

Create the free account, verify the sender, and set the API key on the Serverpod host. If Brevo is down or the daily quota is used, Echo returns an email error and notes, playback, and auth still work. Local development can copy verification codes from the Serverpod log when Brevo is not configured.

## Later migration to Serverpod Cloud

The business logic lives in Serverpod endpoints and services, so the same project can move later:

```bash
cd server
serverpod cloud launch
```

Serverpod Cloud hosting is a **paid** option. It is not required for this free-tier deployment. The scaffolded GitHub workflow `.github/workflows/deploy.yml` targets Serverpod Cloud and should stay unused unless you intentionally choose that paid host.

## Project layout

- `server` — Serverpod API, models, services, migrations, tests
- `client` — generated type-safe client
- `flutter` — Flutter web UI

## Free-tier limits to remember

- No paid transcription, TTS, cloning, or email APIs are required. Brevo Free is enough for auth codes and note emails within 300 sends per day.
- Browser speech recognition needs a supported browser and microphone permission. Typed notes remain available when it is missing.
- Fish Audio free TTS can be slow or down; playback still works through the browser.
- The cloning button creates a labeled demo voice id.
- Real-time streams need a reachable Serverpod WebSocket. Cloud Run scale-to-zero will drop idle streams.
