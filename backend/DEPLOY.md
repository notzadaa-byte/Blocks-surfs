# Deploying Blocks Surf backend

## Required one-time account setup
1. Create a Supabase project at https://supabase.com/dashboard.
2. In SQL Editor, run `backend/supabase-setup.sql`.
3. Install Supabase CLI on a computer and link the project.
4. Set function secrets:
   `supabase secrets set SUPABASE_URL=https://YOUR_PROJECT.supabase.co SUPABASE_SERVICE_ROLE_KEY=YOUR_SERVICE_ROLE_KEY`
5. Deploy:
   `supabase functions deploy submit-score`

The function validates the user's access token and basic score fields. It does **not** prove that a score is legitimate; a fully cheat-resistant game requires server-authoritative simulation or replay verification.

## Credentials needed to connect the browser game
The game needs only the project URL and the public anon key. Never place the service-role key in HTML, JavaScript, GitHub Pages, or a screenshot. Add the public values to the game's configuration only after the project exists.

## What remains outside this repository
Creating the Supabase project, enabling email auth, setting secrets, deploying the function and testing a real account require access to your Supabase account. Do not share passwords or service-role keys in chat.
