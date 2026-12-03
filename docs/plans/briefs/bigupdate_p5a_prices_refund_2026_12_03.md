# Phase P5a: role prices to 3,000 and the refund of the difference

Read `docs/plans/briefs/bigupdate_common_2026_12_03.md` first, including its Skills section. Build **steps 1 and 2 only** of section «P5» in `docs/plans/BIG-UPDATE-2026-12-PLAN.md`. Step 3 (the Sahra entitlement) waits for P6, so do not touch it.

## Facts to check first
- Role items live in `reward_catalog`: `role_silencer`, `role_elder`, `role_sniper`, kind `role`. Their prices were set in `supabase/migrations/20261007000700_role_unlocks_store_v4.sql`. Grep for any later price change.
- Find how a coin purchase of a role is recorded: the ledger table, its reason codes, and what row ties a user to the price they paid. Coin credits must go through the existing ledger or wallet functions, never a direct balance update.
- Find how the server queues a push: grep `push_outbox` or the existing push-sweep job, and copy an existing one-off push.

## Build
1. Migration `supabase/migrations/20261203000400_role_price_3000.sql`:
   - Set every `kind = 'role'` catalog row's coin price to 3,000.
   - For every past coin purchase of a role item at a price above 3,000, credit `paid - 3000` once. Use ledger reason `price_drop_2026_12`. Make it idempotent by purchase id: a unique key or `not exists`, so running the migration twice credits once.
   - Purchases that were refunded or revoked (see `20261009001500_refund_revokes_items.sql`) get nothing.
   - Queue one push per credited user: title «نزّلنا أسعار الأدوار», body «رجّعنالك الفرق في محفظتك».
   - Record the count of credited users and coins in `product_metric_daily(event='economy', prop='price_drop_refund_users' / 'price_drop_refund_coins')`.
2. Live 1.7.0 clients read prices from the server. Confirm this by grepping the client store code and say in the report where the price comes from. If any price is hardcoded in the app, report it and do not change app code.

## Tests
A SQL contract `supabase/tests/role_price_3000.sql` covering:
- the prices are 3,000;
- a 7,000 buyer gets 4,000 back once (the migration body run twice still gives one credit);
- a refunded purchase gets nothing;
- a buyer at 3,000 or less gets nothing;
- one push is queued per credited user.

Run it with `node tool/test_sql_without_docker.mjs role_price_3000.sql`. Give the bare file name: the runner adds `supabase/tests/`.

## Not in scope
Store UI, the Sahra, the new roles, and any other price. Do not commit (the index may be read-only for you); Claude commits and applies it live.
