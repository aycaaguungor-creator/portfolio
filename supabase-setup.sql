-- AYÇA GÜNGÖR PORTFÖYÜ / SUPABASE SQL
-- 1) Önce Supabase Authentication > Users bölümünden kendi hesabını oluştur.
-- 2) Aşağıdaki YOUR_USER_UUID yerine o kullanıcının UUID'sini yaz ve SQL'i çalıştır.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade
);
create table if not exists public.brands (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text default '',
  sort integer not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text default '',
  sort integer not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.works (
  id uuid primary key default gen_random_uuid(),
  brand_id uuid references public.brands(id) on delete cascade,
  project_id uuid references public.projects(id) on delete cascade,
  title text not null,
  category text default '',
  description text default '',
  url text not null,
  sort integer not null default 0,
  created_at timestamptz not null default now(),
  constraint works_one_parent check ((brand_id is not null)::int + (project_id is not null)::int = 1)
);

insert into public.admin_users(user_id) values ('YOUR_USER_UUID') on conflict do nothing;

insert into public.brands(name,sort) values
('Menkie',0),('Atlas Trafo',1),('Medikal Burada',2),('Europrotel',3),('Karion',4),
('LS Tractor',5),('Hüner Lojistik',6),('Öncü Salça',7),('Luwi',8),('K.F.C. Gıda',9)
on conflict do nothing;
insert into public.projects(title,description,sort)
select 'Posterler ve Kolajlar','Kişisel poster ve kolaj denemelerim.',0
where not exists(select 1 from public.projects);

alter table public.admin_users enable row level security;
alter table public.brands enable row level security;
alter table public.projects enable row level security;
alter table public.works enable row level security;

-- Herkes görebilir; yalnızca admin_users tablosundaki hesap yazabilir.
create policy "Public can read brands" on public.brands for select using (true);
create policy "Admin manages brands" on public.brands for all
using (exists(select 1 from public.admin_users a where a.user_id=auth.uid()))
with check (exists(select 1 from public.admin_users a where a.user_id=auth.uid()));

create policy "Public can read projects" on public.projects for select using (true);
create policy "Admin manages projects" on public.projects for all
using (exists(select 1 from public.admin_users a where a.user_id=auth.uid()))
with check (exists(select 1 from public.admin_users a where a.user_id=auth.uid()));

create policy "Public can read works" on public.works for select using (true);
create policy "Admin manages works" on public.works for all
using (exists(select 1 from public.admin_users a where a.user_id=auth.uid()))
with check (exists(select 1 from public.admin_users a where a.user_id=auth.uid()));

-- Admin listesine sadece kendi hesabını ekleyebilmek de yetki gerektirir.
create policy "Admins can read admin list" on public.admin_users for select
using (user_id=auth.uid());
-- Storage > New bucket: portfolio, Public bucket = ON.
-- Storage policies:
create policy "Public can view portfolio files" on storage.objects for select
using (bucket_id='portfolio');
create policy "Admin uploads portfolio files" on storage.objects for insert
with check (bucket_id='portfolio' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "Admin deletes portfolio files" on storage.objects for delete
using (bucket_id='portfolio' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
