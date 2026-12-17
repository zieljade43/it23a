create table public.inquiries (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 2 and 80),
  phone text not null check (phone ~ '^(09|\+639)[0-9]{9}$'),
  email text check (char_length(email) <= 120),
  message text not null check (char_length(message) between 10 and 1000),
  created_at timestamptz not null default now()
);

alter table public.inquiries enable row level security;
grant insert on public.inquiries to anon;

-- Visitors can add inquiries but cannot read, edit or delete them.
create policy "visitors can send inquiries"
  on public.inquiries for insert to anon with check (true);
