begin;

do $$
begin
  if to_regclass('public.farm_fields') is null then
    raise exception 'Required table public.farm_fields does not exist';
  end if;
end;
$$;

do $$
declare
  area_type text;
  unit_type text;
begin
  select data_type
  into area_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farm_fields'
    and column_name = 'cultivated_area';

  if area_type is null then
    raise exception 'public.farm_fields.cultivated_area is missing';
  end if;

  select data_type
  into unit_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farm_fields'
    and column_name = 'area_unit';

  if unit_type is null then
    raise exception 'public.farm_fields.area_unit is missing';
  end if;
  if unit_type not in ('text', 'character varying', 'character') then
    raise exception 'public.farm_fields.area_unit must be TEXT';
  end if;
end;
$$;

do $$
declare
  area_type text;
begin
  select data_type
  into area_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farm_fields'
    and column_name = 'cultivated_area';

  if area_type in ('text', 'character varying', 'character') then
    if exists (
      select 1
      from public.farm_fields
      where cultivated_area is not null
        and btrim(cultivated_area::text) <> ''
        and cultivated_area::text !~ '^[+]?[0-9]+([.][0-9]+)?$'
    ) then
      raise exception
        'Cannot convert cultivated_area to NUMERIC: invalid text value exists';
    end if;

    execute 'alter table public.farm_fields
      alter column cultivated_area type numeric
      using cultivated_area::numeric';
  elsif area_type <> 'numeric' then
    raise exception
      'public.farm_fields.cultivated_area must be NUMERIC or safely convertible TEXT';
  end if;
end;
$$;

do $$
declare
  unit_type text;
begin
  select data_type
  into unit_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farm_fields'
    and column_name = 'area_unit';

  if unit_type in ('character varying', 'character') then
    execute 'alter table public.farm_fields
      alter column area_unit type text
      using area_unit::text';
  end if;
end;
$$;

alter table public.farm_fields
  alter column cultivated_area set not null,
  alter column area_unit set not null;

do $$
begin
  if exists (
    select 1
    from public.farm_fields
    where cultivated_area is null or cultivated_area <= 0
  ) then
    raise exception
      'Cannot enforce positive cultivated_area: NULL or non-positive value exists';
  end if;

  if exists (
    select 1
    from public.farm_fields
    where area_unit is not null
      and btrim(area_unit) not in (
        'අක්කර',
        'ලාස්',
        'Acre',
        'Acres',
        'Perch',
        'Laas',
        'ලාස'
      )
  ) then
    raise exception
      'Cannot normalize area_unit: unsupported unit value exists';
  end if;
end;
$$;

update public.farm_fields
set area_unit = case
  when btrim(area_unit) in ('Acre', 'Acres', 'අක්කර') then 'අක්කර'
  when btrim(area_unit) in ('Perch', 'Laas', 'ලාස්', 'ලාස') then 'ලාස්'
  else btrim(area_unit)
end
where area_unit is not null;

alter table public.farm_fields
  drop constraint if exists farm_fields_cultivated_area_positive;

alter table public.farm_fields
  add constraint farm_fields_cultivated_area_positive
  check (cultivated_area > 0);

alter table public.farm_fields
  drop constraint if exists farm_fields_area_unit_check;

alter table public.farm_fields
  add constraint farm_fields_area_unit_check
  check (area_unit in ('අක්කර', 'ලාස්'));

create index if not exists farm_fields_user_id_idx
  on public.farm_fields(user_id);

alter table public.farm_fields enable row level security;

grant select, insert, update, delete
  on public.farm_fields
  to authenticated;

drop policy if exists "farm_fields_select_own" on public.farm_fields;
create policy "farm_fields_select_own"
  on public.farm_fields
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "farm_fields_insert_own" on public.farm_fields;
create policy "farm_fields_insert_own"
  on public.farm_fields
  for insert
  to authenticated
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1
      from public.farmer_details fd
      where fd.user_id = farm_fields.user_id
    )
  );

drop policy if exists "farm_fields_update_own" on public.farm_fields;
create policy "farm_fields_update_own"
  on public.farm_fields
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1
      from public.farmer_details fd
      where fd.user_id = farm_fields.user_id
    )
  );

drop policy if exists "farm_fields_delete_own" on public.farm_fields;
create policy "farm_fields_delete_own"
  on public.farm_fields
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);

commit;
