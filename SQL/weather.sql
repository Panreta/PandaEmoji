-- Weather for each diary day (Panda Notebook).
-- Run once in Supabase > SQL Editor. Existing rows keep weather = null.
alter table public.entries
  add column if not exists weather text
  check (weather is null or weather in ('sunny', 'rainy', 'cloudy', 'stormy', 'snowy'));
