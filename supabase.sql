-- Ejecuta en Supabase > SQL Editor.
-- Datos aislados por usuario autenticado. Autoriza únicamente los dos correos indicados
-- creando cuentas en Authentication > Users (no habilites registro público).
create table if not exists public.prospectos (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 nombre text not null, telefono text, zona text, interes text, seguimiento date, monto numeric default 0,
 estado text default 'Nuevo', notas text, created_at timestamptz default now()
);
create table if not exists public.clientes (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 nombre text not null, telefono text, zona text, producto text, monto numeric default 0, renovacion date,
 estado text default 'Activo', notas text, created_at timestamptz default now()
);
create table if not exists public.citas (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 nombre text not null, fecha date not null, hora text, tipo text, detalle text, created_at timestamptz default now()
);
create table if not exists public.notas (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 titulo text not null, contenido text not null, created_at timestamptz default now()
);
alter table public.prospectos enable row level security;
alter table public.clientes enable row level security;
alter table public.citas enable row level security;
alter table public.notas enable row level security;
do $$ declare t text; begin
 foreach t in array array['prospectos','clientes','citas','notas'] loop
  execute format('drop policy if exists "owner only" on public.%I',t);
  execute format('create policy "owner only" on public.%I for all to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid())',t);
 end loop;
end $$;
-- Desactiva el registro público en Authentication > Settings > Sign In / Providers.
-- Crea manualmente SOLO los dos usuarios permitidos. No compartas contraseñas.
