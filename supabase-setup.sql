-- TEAM IDEA NOTE / Supabase SQL Editor에서 전체 실행
create extension if not exists pgcrypto;

create table if not exists public.ideas (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  note text not null default '',
  x double precision not null default 60,
  y double precision not null default 60,
  author_email text,
  created_at timestamptz not null default now()
);

create table if not exists public.idea_links (
  id uuid primary key default gen_random_uuid(),
  from_id uuid not null references public.ideas(id) on delete cascade,
  to_id uuid not null references public.ideas(id) on delete cascade,
  created_at timestamptz not null default now(),
  constraint no_self_link check (from_id <> to_id),
  constraint unique_idea_link unique (from_id, to_id)
);

alter table public.ideas enable row level security;
alter table public.idea_links enable row level security;

drop policy if exists "team members can read ideas" on public.ideas;
create policy "team members can read ideas" on public.ideas for select to authenticated using (true);
drop policy if exists "team members can add ideas" on public.ideas;
create policy "team members can add ideas" on public.ideas for insert to authenticated with check (true);
drop policy if exists "team members can edit ideas" on public.ideas;
create policy "team members can edit ideas" on public.ideas for update to authenticated using (true) with check (true);
drop policy if exists "team members can delete ideas" on public.ideas;
create policy "team members can delete ideas" on public.ideas for delete to authenticated using (true);

drop policy if exists "team members can read links" on public.idea_links;
create policy "team members can read links" on public.idea_links for select to authenticated using (true);
drop policy if exists "team members can add links" on public.idea_links;
create policy "team members can add links" on public.idea_links for insert to authenticated with check (true);
drop policy if exists "team members can delete links" on public.idea_links;
create policy "team members can delete links" on public.idea_links for delete to authenticated using (true);

do $$ begin
  alter publication supabase_realtime add table public.ideas;
exception when duplicate_object then null;
end $$;
do $$ begin
  alter publication supabase_realtime add table public.idea_links;
exception when duplicate_object then null;
end $$;
