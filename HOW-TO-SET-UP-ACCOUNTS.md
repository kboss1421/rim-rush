# Turn on accounts, online play and the leaderboard

> **Already done (2026-12-05):** the Supabase project `rim-rush` exists, the database is set up, and `config.js` is filled in. What's left is step 3 (turn off "Confirm email") and step 5 (upload to GitHub). The other steps are kept here for reference.

These steps connect your copy of Rim Rush to a free Supabase server. Once it's connected, players sign in with their own email and password; nobody needs a Claude account. One time, about 10 minutes, on your PC.

## 1. Create the server

1. Go to supabase.com and sign up (free).
2. Click **New project**. Pick any name (for example `rim-rush`), set a database password (save it somewhere; the game doesn't need it), choose the region closest to you, and click **Create new project**. Wait about 2 minutes while it starts.

## 2. Set up the database

1. In the left menu, open **SQL Editor**, then click **New query**.
2. Open `supabase-setup.sql` from this folder, copy everything in it, and paste it into the editor.
3. Click **Run**. It should say "Success. No rows returned".

## 3. Let people sign in without an email check

Supabase's free email sender only sends to you, so turn off the confirmation email:

1. Left menu: **Authentication**, then **Sign In / Providers** (on some versions: **Providers**, then **Email**).
2. Make sure **Email** is enabled, then turn **off** "Confirm email". Click **Save**.

Players can then create an account with any email and a password of 6+ characters and start playing right away. Because there are no confirmation emails, there's also no "forgot password" email. A player who forgets their password can make a new account.

## 4. Connect the game

1. Left menu: **Project Settings**, then **API** (on some versions: **Data API** for the URL and **API Keys** for the key).
2. Copy the **Project URL** and the **anon public** key (it may be called the **publishable** key).
3. Open `config.js` in this folder in Notepad and paste them between the quotes:
   ```js
   supabaseUrl: 'https://abcdefghijkl.supabase.co',
   supabaseKey: 'eyJhbGciOi...'
   ```
   Both values are meant to be public. The database rules from step 2 stop players from changing each other's data or their own rating.
4. Save the file.

## 5. Upload to GitHub Pages

Upload these files to your `rim-rush` repository, replacing the old ones: `index.html`, `config.js`, `sw.js`. Open the game on your phone with internet, close it, and open it again to get the update.

Send your friends the same `https://YOUR-USERNAME.github.io/rim-rush/` address. They tap **Sign in**, create an account, then **PLAY ONLINE**, then **FIND A MATCH**.

## Limits of the free plan

- Online matches send about 25 messages a second. The free plan allows about 2 million messages a month (roughly 20+ hours of online play) and a few matches at the same time. That's plenty for friends; Supabase emails you if you get close.
- Free projects pause after a week with no activity. If that happens, open supabase.com and click **Restore**.

## How ranked works

- Every online game between two signed-in players is ranked. Everyone starts at 1000; beating a higher-rated player gains more.
- Ranks: Bronze, Silver 1050, Gold 1150, Platinum 1250, Diamond 1400, Legend 1550.
- Both players' games report the winner, and the rating only changes when they agree. Someone who quits before the end doesn't get a loss.
