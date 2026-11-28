-- Casa Crew — Storage.
-- media:     {org}/personal/{user}/{file}   file personali (foto, ritratti)
--            {org}/shared/{file}            file dell'agenzia (loghi, galleria, font)
-- knowledge: {org}/{file}                   documenti per il chatbot (solo admin)

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values
  ('media', 'media', false, 20971520,
   array['image/png', 'image/jpeg', 'image/webp', 'font/woff2', 'font/woff', 'font/ttf', 'font/otf']),
  ('knowledge', 'knowledge', false, 20971520,
   array['application/pdf', 'text/plain'])
on conflict (id) do nothing;

create or replace function app.media_readable(path text)
returns boolean language sql stable as $$
  select app.is_member(app.try_uuid((storage.foldername(path))[1]))
     and (
       (storage.foldername(path))[2] = 'shared'
       or ((storage.foldername(path))[2] = 'personal' and (storage.foldername(path))[3] = auth.uid()::text)
       or app.is_admin(app.try_uuid((storage.foldername(path))[1]))
     );
$$;

create or replace function app.media_writable(path text)
returns boolean language sql stable as $$
  select app.is_member(app.try_uuid((storage.foldername(path))[1]))
     and (
       ((storage.foldername(path))[2] = 'personal' and (storage.foldername(path))[3] = auth.uid()::text)
       or ((storage.foldername(path))[2] = 'shared' and app.is_admin(app.try_uuid((storage.foldername(path))[1])))
     );
$$;

grant execute on function app.media_readable(text), app.media_writable(text) to authenticated, service_role;

create policy media_select on storage.objects for select to authenticated
  using (bucket_id = 'media' and app.media_readable(name));
create policy media_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'media' and app.media_writable(name));
create policy media_update on storage.objects for update to authenticated
  using (bucket_id = 'media' and app.media_writable(name))
  with check (bucket_id = 'media' and app.media_writable(name));
create policy media_delete on storage.objects for delete to authenticated
  using (bucket_id = 'media' and app.media_writable(name));

create policy knowledge_objects_admin on storage.objects for all to authenticated
  using (bucket_id = 'knowledge' and app.is_admin(app.try_uuid((storage.foldername(name))[1])))
  with check (bucket_id = 'knowledge' and app.is_admin(app.try_uuid((storage.foldername(name))[1])));
