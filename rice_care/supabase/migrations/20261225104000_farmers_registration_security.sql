begin;

do $$
begin
  if to_regclass('public.farmer_details') is null then
    raise exception 'public.farmer_details does not exist';
  end if;
end;
$$;

do $$
declare
  column_record record;
begin
  select data_type, udt_name
  into column_record
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farmer_details'
    and column_name = 'user_id';

  if column_record is null then
    raise exception 'Missing required column public.farmer_details.user_id';
  end if;
  if column_record.udt_name <> 'uuid' then
    raise exception 'public.farmer_details.user_id must use uuid, found %',
      column_record.udt_name;
  end if;

  select data_type, udt_name
  into column_record
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farmer_details'
    and column_name = 'nic_number';

  if column_record is null then
    raise exception 'Missing required column public.farmer_details.nic_number';
  end if;
  if column_record.data_type <> 'text' then
    raise exception 'public.farmer_details.nic_number must use text, found %',
      column_record.data_type;
  end if;

  if exists (
    select 1
    from (values
      ('farmer_name'),
      ('farmer_age'),
      ('cultivated_area'),
      ('area_unit'),
      ('rice_variety'),
      ('rice_age_months'),
      ('created_at')
    ) required(column_name)
    where not exists (
      select 1
      from information_schema.columns c
      where c.table_schema = 'public'
        and c.table_name = 'farmer_details'
        and c.column_name = required.column_name
    )
  ) then
    raise exception
      'public.farmer_details is missing one or more required columns';
  end if;
end;
$$;

do $$
begin
  if exists (
    select 1
    from public.farmer_details
    where user_id is null
       or nic_number is null
       or farmer_name is null
       or farmer_age is null
       or cultivated_area is null
       or area_unit is null
       or rice_variety is null
       or rice_age_months is null
  ) then
    raise exception
      'Cannot set required farmer columns to NOT NULL because existing rows contain NULL values';
  end if;
end;
$$;

do $$
begin
  if exists (
    select 1
    from public.farmer_details
    group by user_id
    having count(*) > 1
  ) then
    raise exception
      'Cannot add unique(user_id): duplicate user_id values exist';
  end if;

  if exists (
    select 1
    from public.farmer_details
    group by nic_number
    having count(*) > 1
  ) then
    raise exception
      'Cannot add unique(nic_number): duplicate NIC values exist';
  end if;
end;
$$;

alter table public.farmer_details
  alter column user_id set not null,
  alter column nic_number set not null,
  alter column farmer_name set not null,
  alter column farmer_age set not null,
  alter column cultivated_area set not null,
  alter column area_unit set not null,
  alter column rice_variety set not null,
  alter column rice_age_months set not null,
  alter column user_id set default auth.uid(),
  alter column created_at set default now();

do $$
declare
  user_id_attnum smallint;
  nic_attnum smallint;
  auth_user_id_attnum smallint;
begin
  select attnum
  into user_id_attnum
  from pg_attribute
  where attrelid = 'public.farmer_details'::regclass
    and attname = 'user_id'
    and not attisdropped;

  select attnum
  into nic_attnum
  from pg_attribute
  where attrelid = 'public.farmer_details'::regclass
    and attname = 'nic_number'
    and not attisdropped;

  select attnum
  into auth_user_id_attnum
  from pg_attribute
  where attrelid = 'auth.users'::regclass
    and attname = 'id'
    and not attisdropped;

  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farmer_details'::regclass
      and contype in ('p', 'u')
      and conkey = array[user_id_attnum]::smallint[]
  ) then
    execute 'alter table public.farmer_details
      add constraint farmer_details_user_id_key unique (user_id)';
  end if;

  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farmer_details'::regclass
      and contype = 'u'
      and conkey = array[nic_attnum]::smallint[]
  ) then
    execute 'alter table public.farmer_details
      add constraint farmer_details_nic_number_key unique (nic_number)';
  end if;

  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farmer_details'::regclass
      and contype = 'f'
      and conkey = array[user_id_attnum]::smallint[]
      and confrelid = 'auth.users'::regclass
      and confkey = array[auth_user_id_attnum]::smallint[]
  ) then
    execute 'alter table public.farmer_details
      add constraint farmer_details_user_id_fkey
      foreign key (user_id) references auth.users(id) on delete cascade';
  end if;
end;
$$;

alter table public.farmer_details enable row level security;

grant select, insert, update, delete
  on public.farmer_details
  to authenticated;

drop policy if exists "farmer_details_select_own"
  on public.farmer_details;
create policy "farmer_details_select_own"
  on public.farmer_details
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_insert_own"
  on public.farmer_details;
create policy "farmer_details_insert_own"
  on public.farmer_details
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_update_own"
  on public.farmer_details;
create policy "farmer_details_update_own"
  on public.farmer_details
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_delete_own"
  on public.farmer_details;
create policy "farmer_details_delete_own"
  on public.farmer_details
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);

commit;
