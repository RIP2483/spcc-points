-- ============================================================
-- SPCC — Allow Exco (including President) to submit points for
--        Committee Members and Department Heads
-- Run this in your Supabase SQL Editor
-- ============================================================

drop policy if exists "pt: exco inserts" on public.point_transactions;

create policy "pt: exco inserts" on public.point_transactions
  for insert with check (
    public.my_role() = 'exco'
    and member_id != auth.uid()
    and awarded_by = auth.uid()
    and member_id in (
      select id from public.users where role in ('committee', 'head')
    )
  );
