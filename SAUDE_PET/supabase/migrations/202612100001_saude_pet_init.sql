-- Saúde Pet 1.0: schema inicial para usuários autenticados.
-- Visitantes mantêm seus dados somente no dispositivo.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.pets (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 80),
  species text not null check (char_length(species) between 1 and 80),
  breed text,
  sex text check (sex in ('male','female','unknown')),
  birth_date date,
  weight_kg numeric(8,3) check (weight_kg is null or weight_kg > 0),
  notes text,
  photo_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.health_records (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  pet_id uuid not null references public.pets(id) on delete cascade,
  record_type text not null check (record_type in ('symptom','vaccination','medication','consultation','weight','note')),
  title text not null check (char_length(title) between 1 and 120),
  description text,
  observed_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  constraint health_records_pet_owner_fk foreign key (pet_id, owner_id)
    references public.pets(id, owner_id) on delete cascade
);

alter table public.pets
  add constraint pets_id_owner_unique unique (id, owner_id);

create table if not exists public.reminders (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  pet_id uuid not null,
  title text not null check (char_length(title) between 1 and 120),
  reminder_type text not null check (reminder_type in ('vaccine','medication','consultation','hygiene','other')),
  due_at timestamptz not null,
  completed_at timestamptz,
  notes text,
  created_at timestamptz not null default now(),
  constraint reminders_pet_owner_fk foreign key (pet_id, owner_id)
    references public.pets(id, owner_id) on delete cascade
);

create index if not exists pets_owner_idx on public.pets(owner_id);
create index if not exists health_records_owner_pet_date_idx on public.health_records(owner_id, pet_id, observed_at desc);
create index if not exists reminders_owner_due_idx on public.reminders(owner_id, due_at);

alter table public.profiles enable row level security;
alter table public.pets enable row level security;
alter table public.health_records enable row level security;
alter table public.reminders enable row level security;

create policy "profiles_select_own" on public.profiles
  for select to authenticated using (id = (select auth.uid()));
create policy "profiles_insert_own" on public.profiles
  for insert to authenticated with check (id = (select auth.uid()));
create policy "profiles_update_own" on public.profiles
  for update to authenticated using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

create policy "pets_select_own" on public.pets
  for select to authenticated using (owner_id = (select auth.uid()));
create policy "pets_insert_own" on public.pets
  for insert to authenticated with check (owner_id = (select auth.uid()));
create policy "pets_update_own" on public.pets
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));
create policy "pets_delete_own" on public.pets
  for delete to authenticated using (owner_id = (select auth.uid()));

create policy "health_records_select_own" on public.health_records
  for select to authenticated using (owner_id = (select auth.uid()));
create policy "health_records_insert_own" on public.health_records
  for insert to authenticated with check (
    owner_id = (select auth.uid()) and exists (
      select 1 from public.pets p
      where p.id = pet_id and p.owner_id = (select auth.uid())
    )
  );
create policy "health_records_update_own" on public.health_records
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));
create policy "health_records_delete_own" on public.health_records
  for delete to authenticated using (owner_id = (select auth.uid()));

create policy "reminders_select_own" on public.reminders
  for select to authenticated using (owner_id = (select auth.uid()));
create policy "reminders_insert_own" on public.reminders
  for insert to authenticated with check (
    owner_id = (select auth.uid()) and exists (
      select 1 from public.pets p
      where p.id = pet_id and p.owner_id = (select auth.uid())
    )
  );
create policy "reminders_update_own" on public.reminders
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));
create policy "reminders_delete_own" on public.reminders
  for delete to authenticated using (owner_id = (select auth.uid()));

-- Explicit grants for the Data API; RLS remains the row-level boundary.
grant select, insert, update, delete on public.pets to authenticated;
grant select, insert, update, delete on public.health_records to authenticated;
grant select, insert, update, delete on public.reminders to authenticated;
grant select, insert, update on public.profiles to authenticated;
