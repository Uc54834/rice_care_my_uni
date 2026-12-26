begin;

do $$
begin
  if not exists (
    select 1
    from storage.buckets
    where id = 'rice-disease-images'
  ) then
    raise exception 'Required private bucket rice-disease-images does not exist';
  end if;

  update storage.buckets
  set public = false
  where id = 'rice-disease-images';
end;
$$;

create table if not exists public.prediction_history (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  image_path text not null,
  predicted_disease text not null,
  confidence numeric not null
    check (confidence >= 0 and confidence <= 100),
  created_at timestamptz not null default now(),
  constraint prediction_history_image_path_owner
    check (image_path ~ ('^' || user_id::text || '/[^/]+[.]jpg$')),
  constraint prediction_history_user_image_unique
    unique (user_id, image_path)
);

create index if not exists prediction_history_user_created_at_idx
  on public.prediction_history (user_id, created_at desc);

alter table public.prediction_history enable row level security;

grant select, insert, delete
  on public.prediction_history
  to authenticated;

drop policy if exists prediction_history_owner_guard
  on public.prediction_history;
create policy prediction_history_owner_guard
  on public.prediction_history
  as restrictive
  for all
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists prediction_history_select_own
  on public.prediction_history;
create policy prediction_history_select_own
  on public.prediction_history
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists prediction_history_insert_own
  on public.prediction_history;
create policy prediction_history_insert_own
  on public.prediction_history
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists prediction_history_delete_own
  on public.prediction_history;
create policy prediction_history_delete_own
  on public.prediction_history
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists rice_disease_images_owner_guard
  on storage.objects;
create policy rice_disease_images_owner_guard
  on storage.objects
  as restrictive
  for all
  to authenticated
  using (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  )
  with check (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists rice_disease_images_select_own
  on storage.objects;
create policy rice_disease_images_select_own
  on storage.objects
  for select
  to authenticated
  using (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists rice_disease_images_insert_own
  on storage.objects;
create policy rice_disease_images_insert_own
  on storage.objects
  for insert
  to authenticated
  with check (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists rice_disease_images_update_own
  on storage.objects;
create policy rice_disease_images_update_own
  on storage.objects
  for update
  to authenticated
  using (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  )
  with check (
    bucket_id = 'rice-disease-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

commit;
