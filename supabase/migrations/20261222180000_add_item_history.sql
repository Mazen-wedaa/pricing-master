-- Persist replacement-pricing inputs and calculation history per item.
-- Safe to run more than once.
alter table public.items
  add column if not exists history jsonb not null default '[]'::jsonb;

update public.items
set history = '[]'::jsonb
where history is null;

alter table public.items
  alter column history set default '[]'::jsonb,
  alter column history set not null;

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conrelid = 'public.items'::regclass
      and conname = 'items_history_is_array'
  ) then
    alter table public.items
      add constraint items_history_is_array
      check (jsonb_typeof(history) = 'array');
  end if;
end $$;
