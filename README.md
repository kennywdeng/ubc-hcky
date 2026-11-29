# UBC Hockey: Player Stats Site

A single web page (`index.html`) where each player signs in with **a login name and password** and sees only their own stats. Coaches see everyone. It reads straight from Supabase, so it updates whenever you run `load_game.py`.

To preview it with made-up data, open `index.html?demo`.

## Where the files go

```
ubc-hockey-analytics/
├── load_game.py
├── create_logins.py      ← here, next to load_game.py (uses your secret key)
├── .env                  ← your Supabase keys
├── logins_....csv        ← created by the script: passwords, keep private
└── ubc-hockey-site/      ← ONLY this folder goes online
    ├── index.html
    ├── setup.sql
    └── README.md
```

## Setup

### 1. Run the database setup (once)
Supabase → **SQL Editor** → **New query** → paste all of `setup.sql` → **Run**.
This lets players compare themselves to the team average (never another player's numbers).

### 2. Add your secret key to `.env`
In `ubc-hockey-analytics/.env` make sure you have:
```
SUPABASE_URL=https://qztiofrzffamshvaznkn.supabase.co
SUPABASE_SERVICE_ROLE_KEY=paste-the-secret-key-here
```
Find the key at Supabase → **Project Settings → API Keys**: the **secret** key (`sb_secret_…`) or the legacy **service_role** key. Never put this key in `index.html` or online.

### 3. Create everyone's logins
In Terminal, from `ubc-hockey-analytics` with your venv active:
```bash
source hcky-analytics/bin/activate
python create_logins.py
```
This creates a login for every UBC player (login name = last name + player ID, e.g. `doust8`), links each one to their stats, and saves a `logins_<date>.csv` with each player's login name and temporary password to hand out. Run it again after new players are added; it skips anyone who already has a login.

Then create your coach login (a coach can see every player):
```bash
python create_logins.py --coach Smith
```
Forgotten password: `python create_logins.py --reset doust8`

### 4. Turn off public sign-ups
Supabase → **Authentication → Sign In / Providers** → turn off **Allow new users to sign up**. Only logins made by the script will work.

### 5. Test on your Mac
```bash
cd ubc-hockey-site
python3 -m http.server 8000
```
Open http://localhost:8000 and sign in with your coach login. Press Ctrl+C to stop.

### 6. Put it online (free)
Go to **app.netlify.com/drop** and drag the `ubc-hockey-site` folder onto the page. Send the link to the team together with each player's login name and temporary password. Players can change their password with the button at the top of the site.

## Good to know
- **Login names** are the last name plus the player's ID in the database (e.g. `doust8`, `sadhrakang13`). The ID never changes and is never reused, so future players with the same last name still get their own login, and a jersey-number change doesn't affect it. Capitals, spaces and hyphens don't matter when typing it: "Sadhra-Kang13" works too.
- **Coach logins** are letters only (e.g. `smith`), so they can never clash with a player's.
- **The key inside `index.html` is safe to publish.** It's the *publishable* key. What each person can see is enforced by the database's security rules.
- **"—" means not tracked, not zero.** Per-game averages only count games where that stat was tracked.
