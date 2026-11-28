# AniQuest ??

AniQuest is an anime showcase and interactive **Anime Diary** web app.

- **Live URL:** [https://aniquest-alpha.vercel.app](https://aniquest-alpha.vercel.app)
- **GitHub:** [https://github.com/jodchristian/AniQuest](https://github.com/jodchristian/AniQuest)

---

## ??? Setting Up Supabase Database

AniQuest supports real-time cloud storage through **Supabase**. By default, it operates with localStorage, but you can connect it directly to your Supabase project in 2 minutes:

### 1. Create a Supabase Project
1. Go to [https://supabase.com](https://supabase.com) and create a free project.

### 2. Run the SQL Schema
1. In your Supabase dashboard, click **SQL Editor** on the left navigation bar.
2. Click **New query** and paste the contents of schema.sql:

\\\sql
create table if not exists public.anime_diary (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  status text not null check (status in ('to-watch', 'completed')),
  rating integer check (rating >= 1 and rating <= 10),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.anime_diary enable row level security;

create policy "Allow public read access" on public.anime_diary for select using (true);
create policy "Allow public insert" on public.anime_diary for insert with check (true);
create policy "Allow public update" on public.anime_diary for update using (true);
create policy "Allow public delete" on public.anime_diary for delete using (true);
\\\

3. Click **Run**.

### 3. Connect to AniQuest
1. Go to your Supabase **Project Settings** -> **API**.
2. Copy your **Project URL** and **anon public Key**.
3. Open [https://aniquest-alpha.vercel.app](https://aniquest-alpha.vercel.app) (or your local build).
4. Scroll down to **My Anime Diary** and click **?? Supabase Settings**.
5. Paste your URL and Anon Key and click **Connect**.
6. The indicator will change to **?? Supabase Connected** and your entries will now sync to the cloud!
