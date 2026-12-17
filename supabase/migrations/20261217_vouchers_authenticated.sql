-- O painel de vouchers e o Painel do Sentir funcionavam só para o papel anon.
-- Com o login do portal, o navegador passa a usar o papel authenticated
-- (a sessão do Supabase Auth é compartilhada no mesmo domínio), e o RLS bloqueava.
-- Libera o mesmo acesso para authenticated.

grant select, insert on public.vouchers to authenticated;

drop policy if exists "vouchers_select_authenticated" on public.vouchers;
create policy "vouchers_select_authenticated" on public.vouchers
  for select to authenticated using (true);

drop policy if exists "vouchers_insert_authenticated" on public.vouchers;
create policy "vouchers_insert_authenticated" on public.vouchers
  for insert to authenticated with check (true);

grant execute on function public.use_voucher(text) to authenticated;
grant execute on function public.save_voucher_document(text, text, text) to authenticated;
grant execute on function public.get_voucher_document(text) to authenticated;
