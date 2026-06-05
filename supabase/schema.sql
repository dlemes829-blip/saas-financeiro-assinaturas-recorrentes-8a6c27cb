-- Supabase schema for SaaS financeiro assinaturas recorrentes
create extension if not exists pgcrypto;

create table if not exists public.saas_financeiro_assinaturas_recorrentes_workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.saas_financeiro_assinaturas_recorrentes_items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.saas_financeiro_assinaturas_recorrentes_workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.saas_financeiro_assinaturas_recorrentes_activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.saas_financeiro_assinaturas_recorrentes_workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.saas_financeiro_assinaturas_recorrentes_workspaces enable row level security;
alter table public.saas_financeiro_assinaturas_recorrentes_items enable row level security;
alter table public.saas_financeiro_assinaturas_recorrentes_activity enable row level security;

create policy "saas_financeiro_assinaturas_recorrentes_workspaces_read" on public.saas_financeiro_assinaturas_recorrentes_workspaces for select using (true);
create policy "saas_financeiro_assinaturas_recorrentes_items_read" on public.saas_financeiro_assinaturas_recorrentes_items for select using (true);
create policy "saas_financeiro_assinaturas_recorrentes_activity_read" on public.saas_financeiro_assinaturas_recorrentes_activity for select using (true);
