-- Cole tudo isso no Supabase: menu "SQL Editor" > "New query" > Run

-- 1) Tabela dos recados da Lívia
create table if not exists public.recados (
  id bigint generated always as identity primary key,
  texto text not null check (char_length(texto) between 1 and 2000),
  criado_em timestamptz not null default now()
);
alter table public.recados enable row level security;

create policy "qualquer um envia recado" on public.recados
  for insert to anon, authenticated with check (true);
create policy "so voce le os recados" on public.recados
  for select to authenticated using (true);
create policy "so voce apaga recados" on public.recados
  for delete to authenticated using (true);

-- 2) Pasta das fotos (pública para ver, só você adiciona e tira)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('fotos', 'fotos', true, 10485760, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

create policy "todo mundo ve as fotos" on storage.objects
  for select to anon, authenticated using (bucket_id = 'fotos');
create policy "so voce adiciona fotos" on storage.objects
  for insert to authenticated with check (bucket_id = 'fotos');
create policy "so voce tira fotos" on storage.objects
  for delete to authenticated using (bucket_id = 'fotos');
