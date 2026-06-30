-- ============================================================
-- FitTrack — Shared helper functions
-- Run this BEFORE 001_core_schema.sql
-- ============================================================

create or replace function public.set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;
