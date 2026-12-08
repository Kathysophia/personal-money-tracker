# Kath's Personal Money Tracker: standalone setup

This version runs without Claude. It is hosted free on GitHub Pages and stores your data in your own free Supabase database, so it syncs between your phone and laptop. It installs on your home screen like an app and keeps working offline; changes made offline sync when you're back online.

Setup takes about 15 minutes and is done once.

## Files

| File | What it is |
|---|---|
| `index.html` | The app |
| `config.js` | Where you paste your two Supabase values (step 2) |
| `setup.sql` | Creates your private data table (step 1) |
| `sw.js`, `manifest.webmanifest`, icons | Offline support and the home-screen icon |

## 1. Create the database (Supabase)

1. Go to https://supabase.com and sign up (free plan).
2. Click **New project**. Pick a name such as `money-tracker`, set a database password (save it somewhere), and choose the **Singapore** region. Wait about a minute for it to start.
3. Open **SQL Editor** → **New query**, paste everything in `setup.sql`, and click **Run**. It should say "Success".
   - This creates one table and turns on row-level security, so each signed-in person can only ever read or write their own rows.

## 2. Connect the app to it

1. In Supabase open **Project Settings** → **API** (sometimes labelled **Data API** / **API Keys**).
2. Copy the **Project URL** and the **anon / public** key (it may be called the *publishable* key). Do **not** use the `service_role` / secret key.
3. Open `config.js` in any text editor and replace the two placeholder values:

```js
window.MT_CONFIG = {
  url: "https://abcdefgh.supabase.co",
  key: "eyJhbGciOi...your anon key..."
};
```

The anon key is designed to be public. Your data stays private because of the row-level security from step 1 and your password.

## 3. Make sign-up simple

In Supabase go to **Authentication** → **Sign In / Providers** → **Email** and turn **off** "Confirm email", then save.
(If you'd rather keep email confirmation on, set **Authentication → URL Configuration → Site URL** to your GitHub Pages address from step 4, so the confirmation link opens the app.)

## 4. Put the app online (GitHub Pages)

1. On GitHub click **New repository**. Name it, for example, `money-tracker`, and make it **Public** (free GitHub Pages needs a public repo; only the app's code is visible, never your data).
2. Click **uploading an existing file**. Drag in **all** the files from this folder, including your edited `config.js`, then click **Commit changes**.
3. Go to **Settings** → **Pages**. Under *Build and deployment* choose **Deploy from a branch**, branch **main**, folder **/ (root)**, then **Save**.
4. After a minute or two your app is live at
   `https://YOUR-GITHUB-USERNAME.github.io/money-tracker/`

## 5. Create your account, then lock the door

1. Open the link and tap **Create my account (first time only)** with your email and a password.
2. Back in Supabase, go to **Authentication** → **Sign In / Providers** and turn **off** "Allow new users to sign up". Now nobody else can create an account on your app.

## 6. Bring your data over from the Claude version

1. In the Claude version: **Settings → Backup & export → Copy backup**.
2. In the new app: **Settings → Backup & account**, paste into the box, and tap **Restore from pasted backup**.

## 7. Add it to your phone's home screen

- **iPhone (Safari):** open the link → Share button → **Add to Home Screen**.
- **Android (Chrome):** open the link → ⋮ menu → **Install app** / **Add to Home screen**.

It now opens full-screen with its own icon.

## Updating the app later

If Claude gives you a new `index.html`, upload it to the repo (replacing the old one). Then open `sw.js`, change `kmt-v1` to `kmt-v2` (or the next number), and upload that too, so phones fetch the new version instead of the cached one.

## Good habits

- Every month or so, use **Copy backup** and paste it into a note. It's cheap insurance.
- Supabase may pause free projects after about a week with no activity. Opening the app regularly keeps it awake; if it does pause, click **Restore project** in the Supabase dashboard. Your data is kept.
- The sync dot at the top shows the status: blue means synced; amber means offline or changes still waiting to sync.
