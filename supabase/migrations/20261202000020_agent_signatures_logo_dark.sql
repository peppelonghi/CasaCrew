-- Aggiunge la variante scura del logo agenzia alle firme dell'agente.
alter table public.agent_signatures
  add column if not exists logo_dark_ref text
  check (char_length(logo_dark_ref) <= 300);
