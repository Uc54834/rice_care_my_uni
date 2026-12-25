begin;

do $$
begin
  if to_regclass('public.farmer_details') is null then
    raise exception 'Required table public.farmer_details does not exist';
  end if;
end;
$$;

do $$
declare
  user_id_type text;
  nic_type text;
begin
  select udt_name
  into user_id_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farmer_details'
    and column_name = 'user_id';

  if user_id_type is null or user_id_type <> 'uuid' then
    raise exception 'public.farmer_details.user_id must be UUID';
  end if;

  select data_type
  into nic_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farmer_details'
    and column_name = 'nic_number';

  if nic_type is null or nic_type <> 'text' then
    raise exception 'public.farmer_details.nic_number must be TEXT';
  end if;

  if exists (
    select 1
    from (values
      ('farmer_name'),
      ('farmer_age'),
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
    raise exception 'public.farmer_details is missing required personal-detail columns';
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
  ) then
    raise exception 'Existing farmer_details rows contain required NULL values';
  end if;

  if exists (
    select 1
    from public.farmer_details
    group by user_id
    having count(*) > 1
  ) then
    raise exception 'Cannot add unique(user_id): duplicate values exist';
  end if;

  if exists (
    select 1
    from public.farmer_details
    group by nic_number
    having count(*) > 1
  ) then
    raise exception 'Cannot add unique(nic_number): duplicate values exist';
  end if;
end;
$$;

alter table public.farmer_details
  alter column user_id set not null,
  alter column nic_number set not null,
  alter column farmer_name set not null,
  alter column farmer_age set not null,
  alter column user_id set default auth.uid(),
  alter column created_at set default now();

do $$
declare
  user_id_attnum smallint;
  nic_attnum smallint;
  auth_user_id_attnum smallint;
begin
  select attnum into user_id_attnum
  from pg_attribute
  where attrelid = 'public.farmer_details'::regclass
    and attname = 'user_id'
    and not attisdropped;

  select attnum into nic_attnum
  from pg_attribute
  where attrelid = 'public.farmer_details'::regclass
    and attname = 'nic_number'
    and not attisdropped;

  select attnum into auth_user_id_attnum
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

create table if not exists public.farm_fields (
  field_id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  cultivated_area numeric not null,
  area_unit text not null,
  rice_variety text not null,
  rice_age_months numeric not null,
  created_at timestamptz not null default now()
);

do $$
declare
  field_id_type text;
  field_id_attnum smallint;
begin
  select udt_name
  into field_id_type
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'farm_fields'
    and column_name = 'field_id';

  if field_id_type is null or field_id_type <> 'uuid' then
    raise exception 'public.farm_fields.field_id must be UUID';
  end if;

  select attnum
  into field_id_attnum
  from pg_attribute
  where attrelid = 'public.farm_fields'::regclass
    and attname = 'field_id'
    and not attisdropped;

  update public.farm_fields
  set field_id = gen_random_uuid()
  where field_id is null;

  update public.farm_fields
  set created_at = now()
  where created_at is null;

  alter table public.farm_fields
    alter column field_id set default gen_random_uuid(),
    alter column field_id set not null,
    alter column user_id set not null,
    alter column cultivated_area set not null,
    alter column area_unit set not null,
    alter column rice_variety set not null,
    alter column rice_age_months set not null,
    alter column created_at set default now(),
    alter column created_at set not null;

  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farm_fields'::regclass
      and contype = 'p'
      and conkey = array[field_id_attnum]::smallint[]
  ) then
    execute 'alter table public.farm_fields
      add constraint farm_fields_field_id_pkey primary key (field_id)';
  end if;
end;
$$;

do $$
declare
  user_id_attnum smallint;
  farmer_user_id_attnum smallint;
begin
  if exists (
    select 1
    from information_schema.columns
    where table_schema = 'public'
      and table_name = 'farm_fields'
      and column_name = 'user_id'
      and is_nullable = 'YES'
  ) then
    raise exception 'public.farm_fields has NULL or incomplete user_id rows';
  end if;

  select attnum
  into user_id_attnum
  from pg_attribute
  where attrelid = 'public.farm_fields'::regclass
    and attname = 'user_id'
    and not attisdropped;

  select attnum
  into farmer_user_id_attnum
  from pg_attribute
  where attrelid = 'public.farmer_details'::regclass
    and attname = 'user_id'
    and not attisdropped;

  if exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farm_fields'::regclass
      and conname = 'farm_fields_user_id_fkey'
      and not (
        contype = 'f'
        and conkey = array[user_id_attnum]::smallint[]
        and confrelid = 'public.farmer_details'::regclass
        and confkey = array[farmer_user_id_attnum]::smallint[]
      )
  ) then
    execute 'alter table public.farm_fields
      drop constraint farm_fields_user_id_fkey';
  end if;

  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'public.farm_fields'::regclass
      and contype = 'f'
      and conkey = array[user_id_attnum]::smallint[]
      and confrelid = 'public.farmer_details'::regclass
      and confkey = array[farmer_user_id_attnum]::smallint[]
  ) then
    execute 'alter table public.farm_fields
      add constraint farm_fields_user_id_fkey
      foreign key (user_id)
      references public.farmer_details(user_id)
      on delete cascade';
  end if;
end;
$$;

do $$
begin
  if exists (
    select 1
    from information_schema.columns
    where table_schema = 'public'
      and table_name = 'farmer_details'
      and column_name = 'cultivated_area'
  ) then
    execute
      'insert into public.farm_fields
        (user_id, cultivated_area, area_unit, rice_variety, rice_age_months)
       select
         fd.user_id,
         fd.cultivated_area,
         fd.area_unit,
         fd.rice_variety,
         fd.rice_age_months
       from public.farmer_details fd
       where fd.cultivated_area is not null
         and fd.area_unit is not null
         and fd.rice_variety is not null
         and fd.rice_age_months is not null
         and not exists (
           select 1
           from public.farm_fields ff
           where ff.user_id = fd.user_id
             and ff.cultivated_area = fd.cultivated_area
             and ff.area_unit = fd.area_unit
             and ff.rice_variety = fd.rice_variety
             and ff.rice_age_months = fd.rice_age_months
         )';

    execute 'alter table public.farmer_details
      drop column cultivated_area,
      drop column area_unit,
      drop column rice_variety,
      drop column rice_age_months';
  end if;
end;
$$;

create index if not exists farm_fields_user_id_idx
  on public.farm_fields(user_id);

alter table public.farmer_details enable row level security;
alter table public.farm_fields enable row level security;

grant select, insert, update, delete
  on public.farmer_details
  to authenticated;

grant select, insert, update, delete
  on public.farm_fields
  to authenticated;

drop policy if exists "farmer_details_select_own" on public.farmer_details;
create policy "farmer_details_select_own"
  on public.farmer_details
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_insert_own" on public.farmer_details;
create policy "farmer_details_insert_own"
  on public.farmer_details
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_update_own" on public.farmer_details;
create policy "farmer_details_update_own"
  on public.farmer_details
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "farmer_details_delete_own" on public.farmer_details;
create policy "farmer_details_delete_own"
  on public.farmer_details
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "farm_fields_select_own" on public.farm_fields;
create policy "farm_fields_select_own"
  on public.farm_fields
  for select
  to authenticated
  using (
    (select auth.uid()) = user_id
    and exists (
      select 1
      from public.farmer_details fd
      where fd.user_id = farm_fields.user_id
    )
  );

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
