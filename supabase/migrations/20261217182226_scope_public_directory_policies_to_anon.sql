drop policy if exists "Public can read visible profiles" on public.profiles;
create policy "Public can read visible profiles" on public.profiles for select to anon using (is_suspended = false);
drop policy if exists "Public can read active links" on public.links;
create policy "Public can read active links" on public.links for select to anon using (
  is_active = true and exists (
    select 1 from public.profiles p
    where p.id = links.profile_id and p.is_suspended = false
  )
);
