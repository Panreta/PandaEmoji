-- Punchlines for Panda Notebook (per user, private).
-- Run once in Supabase > SQL Editor.
create table if not exists public.punchlines (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  title      text not null default '',   -- the setup
  body       text not null default '',   -- the punchline
  created_at timestamptz not null default now()
);
alter table public.punchlines enable row level security;
create policy "read own punchlines"   on public.punchlines for select to authenticated using (user_id = auth.uid());
create policy "insert own punchlines" on public.punchlines for insert to authenticated with check (user_id = auth.uid());
create policy "update own punchlines" on public.punchlines for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "delete own punchlines" on public.punchlines for delete to authenticated using (user_id = auth.uid());
