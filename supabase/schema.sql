-- Table de démonstration demandée dans le sujet (Supabase SQL Editor).
create table if not exists public.note (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  content text,
  created_at timestamptz not null default now()
);

-- RLS est activé par défaut recommandé. Ajouter ensuite des politiques adaptées
-- à votre modèle d'authentification avant d'autoriser les opérations depuis le client.
alter table public.note enable row level security;
