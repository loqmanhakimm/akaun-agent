# Akaun Ejen

App ejen: paste order, keluarkan invois teks (WhatsApp), track bayaran customer dan bayaran ke company, kira commission.

- Hosting: Netlify (auto-deploy dari repo ini)
- Data & login: Supabase (jadual `docs`, storage `resit`)
- Boleh dipasang di phone sebagai app (PWA)

## Setup sekali sahaja

### 1. Supabase
1. Daftar di https://supabase.com, kemudian **New project** (pilih region Singapore).
2. Buka **SQL Editor → New query**, tampal isi `supabase/setup.sql`, tekan **Run**.
3. Buka **Project Settings → API**. Salin **Project URL** dan **anon / publishable key**.

### 2. Netlify
1. Daftar di https://netlify.com guna akaun GitHub yang sama.
2. **Add new site → Import an existing project → GitHub**, pilih repo `akaun-agent`.
3. Biarkan semua tetapan lalai, tekan **Deploy**.

### 3. Buka app
1. Buka link Netlify. App akan minta Supabase URL dan key (sekali bagi setiap peranti).
2. Tekan **Daftar akaun baru**, sahkan e-mel, kemudian log masuk.
3. Selepas akaun kau siap, tutup pendaftaran: Supabase → **Authentication → Sign In / Providers** → matikan **Allow new users to sign up**.

### Pasang di phone
- Android (Chrome): menu ⋮ → **Install app** / **Add to Home screen**
- iPhone (Safari): Share → **Add to Home Screen**

## Fail
- `index.html` — keseluruhan app
- `config.js` — boleh isi URL & key Supabase supaya tak perlu masukkan di setiap peranti
- `supabase/setup.sql` — jadual, keselamatan (RLS) dan storage resit
- `sw.js`, `manifest.webmanifest`, ikon — fungsi app di phone
