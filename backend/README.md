# Blocks Surf online backend

This folder is the backend database foundation for accounts, profiles, global scoreboards, rooms and inventories.

## Setup required (one-time)
1. Create a Supabase project.
2. Open SQL Editor and run `supabase-setup.sql`.
3. Enable an email/password provider in Authentication.
4. Add the project's public URL and anon key to the game's client configuration (never add the service_role key to browser code).

## Current limitations
- The current published game is still a client-side GitHub Pages game. These tables do not automatically connect the game.
- Global login, multiplayer synchronization and online ranking only work after the Supabase project is created and its public credentials are configured in the game.
- Score submissions must be moved behind a server-side Edge Function with run validation before treating the leaderboard as cheat-resistant.
- Real-time multiplayer also needs server-authoritative room/game state; database tables alone are not a finished multiplayer service.
- Owner-only redeem codes must be checked server-side and must never be embedded as secrets in the HTML.
