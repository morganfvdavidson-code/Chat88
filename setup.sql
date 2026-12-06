-- Chat88 database setup (paste into Supabase -> SQL Editor -> New query)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text unique not null
);
create table if not exists public.friendships (
  user_a uuid not null references auth.users(id) on delete cascade,
  user_b uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_a,user_b),
  constraint friendship_order check (user_a < user_b)
);
create table if not exists public.messages (
  id bigint generated always as identity primary key,
  sender_id uuid not null references auth.users(id) on delete cascade,
  receiver_id uuid not null references auth.users(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 2000),
  created_at timestamptz not null default now()
);
create index if not exists messages_pair_time on public.messages(sender_id,receiver_id,created_at);

-- Keep the public profile directory in sync with registered accounts.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id,email) values (new.id, lower(new.email));
  return new;
end;
$$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
alter table public.friendships enable row level security;
alter table public.messages enable row level security;

-- Signed-in users can find a registered account by email to start a conversation.
create policy "Signed-in users can view profiles" on public.profiles
for select to authenticated using (true);
create policy "Users can view their friendships" on public.friendships
for select to authenticated using (auth.uid() = user_a or auth.uid() = user_b);
create policy "Users can create friendships" on public.friendships
for insert to authenticated with check (
  auth.uid() = user_a or auth.uid() = user_b
);
create policy "Users can view their messages" on public.messages
for select to authenticated using (auth.uid() = sender_id or auth.uid() = receiver_id);
create policy "Users can send messages" on public.messages
for insert to authenticated with check (auth.uid() = sender_id and sender_id <> receiver_id);

-- Enable Realtime for instant incoming messages.
do $$ begin
  alter publication supabase_realtime add table public.messages;
exception when duplicate_object then null;
when undefined_object then null;
end $$;
