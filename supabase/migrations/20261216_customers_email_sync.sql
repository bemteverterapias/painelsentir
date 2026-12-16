-- Quando o usuário confirma a troca de e-mail no Supabase Auth,
-- o e-mail em public.customers acompanha.
create or replace function public.sync_customer_email()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  update public.customers set email = left(new.email, 50) where id = new.id;
  return new;
end;
$$;

drop trigger if exists on_auth_user_email_changed on auth.users;
create trigger on_auth_user_email_changed
  after update of email on auth.users
  for each row
  when (old.email is distinct from new.email)
  execute function public.sync_customer_email();
