create table public.rp_points (id uuid primary key, owner uuid not null references auth.users(id), data jsonb not null);
alter table public.rp_points enable row level security;
create policy "Private points" on public.rp_points for all to authenticated using (auth.uid() = owner) with check (auth.uid() = owner);
alter publication supabase_realtime add table public.rp_points;
