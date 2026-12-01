-- QURILMA: minimal Supabase schema for username + password accounts.
-- Run this entire file in Supabase Dashboard > SQL Editor.

create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null unique
    check (username = lower(username) and username ~ '^[a-z0-9_]{3,20}$'),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- The browser key is public by design. RLS ensures each person can only read
-- their own profile row. The trigger below creates the row securely.
revoke all on table public.profiles from anon, authenticated;
grant select on table public.profiles to authenticated;

drop policy if exists "Users can read their own profile" on public.profiles;
create policy "Users can read their own profile"
  on public.profiles
  for select
  to authenticated
  using ((select auth.uid()) = id);

create or replace function public.handle_new_qurilma_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  requested_username text;
begin
  requested_username := lower(coalesce(new.raw_user_meta_data ->> 'username', ''));

  if requested_username !~ '^[a-z0-9_]{3,20}$' then
    raise exception 'Username must be 3-20 lowercase letters, digits, or underscores';
  end if;

  insert into public.profiles (id, username)
  values (new.id, requested_username);

  return new;
end;
$$;

drop trigger if exists on_qurilma_auth_user_created on auth.users;
create trigger on_qurilma_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_qurilma_user();
