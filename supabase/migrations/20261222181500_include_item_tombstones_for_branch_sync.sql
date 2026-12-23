-- Keep soft-deleted rows readable inside the same branch so clients can
-- receive active=false tombstones and remove stale cached products.
-- Supports the current private helper schema and fresh public helper schema.
do $$
begin
  execute 'drop policy if exists items_read on public.items';
  if to_regprocedure('private.can_access_shop(uuid)') is not null then
    execute 'create policy items_read on public.items for select to authenticated using (private.can_access_shop(shop_id))';
  elsif to_regprocedure('public.can_access_shop(uuid)') is not null then
    execute 'create policy items_read on public.items for select to authenticated using (public.can_access_shop(shop_id))';
  else
    raise exception 'No can_access_shop(uuid) helper found; refusing to create a permissive items policy';
  end if;
end $$;
