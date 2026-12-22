# RIHLA v2 — Arabic Adventure
Static website: 12 grades, 24 distinct units, 120 learning entries, 12 boss challenges. Sample syllabus, not official curriculum mapping. No build required.

## Deployment
1. Extract ZIP; upload all files at repository root on GitHub.
2. Import repository on Vercel, Framework Preset Other, no build command, root output.
3. Guest mode works without backend. For online accounts create a new Supabase project, run setup.sql once in SQL Editor, copy Project URL and public publishable/anon key into config.js, commit and redeploy. Never use service_role key.
4. In Supabase Authentication URL Configuration set Site URL to your Vercel URL; allow email/password signups and configure confirmation email/SMTP as needed.
5. Register teacher as a normal account, confirm email, then administrator runs the commented promotion SQL in setup.sql with verified teacher email. Log out and back in. Teacher creates class, shares code; student registers and joins from Account. Teacher can view aggregate attempts of enrolled students only.

## Limits
Guest progress is separate from online accounts. Online progress is stored locally and synced on saves; last write wins. Scores are calculated in browser, not tamper-proof; use for formative practice, not high-stakes exams. Reports include all attempts by enrolled students, including before joining. Audio uses browser speech synthesis; Arabic voice availability varies. No automatic pronunciation scoring. For minors use school-managed accounts, minimize personal data and obtain appropriate consent. No public leaderboard. SQL/backend and deployment require live testing by administrator.
