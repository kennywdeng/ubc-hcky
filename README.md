# UBC Hockey: Player Stats Site

A private stats portal for the UBC hockey team. Each player signs in and sees a personal dashboard built from the stats tracked during every game: how they're playing, how that's changing from game to game, and how they compare with their teammates at the same position.

The stats come from the team's game-tracking spreadsheets, which are cleaned and loaded into a database after each game. The site always shows the latest data, so a new game appears as soon as it's loaded.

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



## Good to know
- **Login names** are the last name plus the player's ID in the database (e.g. `doust8`, `sadhrakang13`). The ID never changes and is never reused, so future players with the same last name still get their own login, and a jersey-number change doesn't affect it. Capitals, spaces and hyphens don't matter when typing it: "Sadhra-Kang13" works too.
- **Coach logins** are letters only (e.g. `smith`), so they can never clash with a player's.
- **The key inside `index.html` is safe to publish.** It's the *publishable* key. What each person can see is enforced by the database's security rules.
- **"—" means not tracked, not zero.** Per-game averages only count games where that stat was tracked.
