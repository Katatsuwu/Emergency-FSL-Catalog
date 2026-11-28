-- Emergency FSL shared image catalog
-- Run ONLY in the Emergency FSL Catalog Supabase project
-- (project ref: wbvtonznefmvliyuvomb), not Cardinal Queue.
-- This permanently removes the legacy voting table and all its vote rows.

drop table if exists public.votes;

-- Enable Anonymous Sign-Ins under Authentication -> Sign In / Providers.

create table if not exists public.fsl_items (
  id uuid primary key default gen_random_uuid(),
  phrase text not null check (char_length(phrase) between 1 and 140),
  category text not null default 'Emergency'
    check (category in ('Emergency','Medical','Fire','Disaster','Rescue','Safety','Other')),
  meaning text check (char_length(meaning) between 1 and 700),
  context text,
  region text,
  image_url text not null,
  storage_path text not null,
  source_label text,
  source_url text,
  notes text,
  review_status text not null default 'unverified'
    check (review_status in ('unverified','reviewed')),
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);

alter table public.fsl_items alter column meaning drop not null;

alter table public.fsl_items enable row level security;
grant select, insert, delete on public.fsl_items to authenticated;

drop policy if exists "Signed-in visitors can read FSL entries" on public.fsl_items;
create policy "Signed-in visitors can read FSL entries"
  on public.fsl_items for select to authenticated using (true);

drop policy if exists "Visitors can add FSL entries as themselves" on public.fsl_items;
create policy "Visitors can add FSL entries as themselves"
  on public.fsl_items for insert to authenticated
  with check (auth.uid() = created_by);

drop policy if exists "Visitors can delete their own FSL entries" on public.fsl_items;
create policy "Visitors can delete their own FSL entries"
  on public.fsl_items for delete to authenticated
  using (auth.uid() = created_by);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('fsl-images', 'fsl-images', true, 12582912, array['image/png','image/jpeg','image/webp','image/gif'])
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Visitors can upload their own FSL images" on storage.objects;
create policy "Visitors can upload their own FSL images"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'fsl-images'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

drop policy if exists "Visitors can delete their own FSL images" on storage.objects;
create policy "Visitors can delete their own FSL images"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'fsl-images'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'fsl_items'
  ) then
    alter publication supabase_realtime add table public.fsl_items;
  end if;
end
$$;
