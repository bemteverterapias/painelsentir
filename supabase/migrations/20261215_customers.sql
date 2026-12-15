-- Tabela customers ligada ao Supabase Auth (auth.users).
-- Senha e sessões ficam no Supabase Auth; aqui só os dados do cadastro.

create table if not exists public.customers (
  id         uuid primary key references auth.users (id) on delete cascade,
  name       varchar(50) not null,
  nickname   varchar(20),
  email      varchar(50) not null unique,
  phone      varchar(11) check (phone ~ '^[0-9]{10,11}$'),
  created_at timestamptz not null default now()
);

alter table public.customers enable row level security;

-- Cada usuário logado vê, cria e edita só o próprio registro.
drop policy if exists "customers_select_own" on public.customers;
create policy "customers_select_own" on public.customers
  for select to authenticated using (auth.uid() = id);

drop policy if exists "customers_insert_own" on public.customers;
create policy "customers_insert_own" on public.customers
  for insert to authenticated with check (auth.uid() = id);

drop policy if exists "customers_update_own" on public.customers;
create policy "customers_update_own" on public.customers
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

grant select, insert, update on public.customers to authenticated;

-- Ao criar um usuário no Auth (supabase.auth.signUp), cria o registro em customers
-- com os dados enviados em options.data: { name, nickname, phone }.
create or replace function public.handle_new_customer()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_phone text := nullif(regexp_replace(coalesce(new.raw_user_meta_data ->> 'phone', ''), '\D', '', 'g'), '');
begin
  insert into public.customers (id, name, nickname, email, phone)
  values (
    new.id,
    left(coalesce(nullif(new.raw_user_meta_data ->> 'name', ''), split_part(new.email, '@', 1)), 50),
    left(nullif(new.raw_user_meta_data ->> 'nickname', ''), 20),
    left(new.email, 50),
    case when v_phone ~ '^[0-9]{10,11}$' then v_phone end
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created_customer on auth.users;
create trigger on_auth_user_created_customer
  after insert on auth.users
  for each row execute function public.handle_new_customer();
