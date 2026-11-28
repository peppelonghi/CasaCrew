-- Template globali neutri (senza branding RE/MAX Platinum).
insert into public.templates (organization_id, slug, name, description, layout, paper, ink, accent, font_preset, title_size)
values
  (null, 'firma',     'Firma',     'Bianco, titolo deciso, firma ampia.',  'firma',  '#ffffff', '#162434', '#e52529', 'sans',  68),
  (null, 'notte',     'Notte',     'Fondo scuro e accenti lime.',          'fascia', '#121619', '#f5f5f2', '#d1ebb0', 'sans',  68),
  (null, 'editorial', 'Editorial', 'Titoli serif e una fascia colorata.',  'fascia', '#faf8f4', '#212e3b', '#9d353e', 'serif', 64)
on conflict do nothing;
