-- Numic map location persistence starter.
-- Review business_id type/ownership relationship against your existing Supabase schema before applying.
create table if not exists public.numic_map_locations (
  id uuid primary key default gen_random_uuid(),
  business_id text not null unique,
  owner_id uuid not null references auth.users(id) on delete cascade,
  latitude double precision not null check (latitude between -90 and 90),
  longitude double precision not null check (longitude between -180 and 180),
  updated_at timestamptz not null default now()
);

alter table public.numic_map_locations enable row level security;

-- Owners can read and manage only their own location row.
create policy "business owners read own map location"
on public.numic_map_locations for select
to authenticated using (owner_id = auth.uid());

create policy "business owners insert own map location"
on public.numic_map_locations for insert
to authenticated with check (owner_id = auth.uid());

create policy "business owners update own map location"
on public.numic_map_locations for update
to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());

create policy "business owners delete own map location"
on public.numic_map_locations for delete
to authenticated using (owner_id = auth.uid());

create index if not exists numic_map_locations_lat_lon_idx
on public.numic_map_locations (latitude, longitude);
