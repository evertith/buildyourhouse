-- Double opt-in (Dec 2026). Run ONCE before deploying the worker that uses it:
--   npx wrangler d1 execute buildyourhouse-newsletter --remote --file=migrations/0001_double_optin.sql
-- Existing rows keep their current status: they count as confirmed as of
-- their signup date, so nobody already on the list has to confirm.
ALTER TABLE subscribers ADD COLUMN confirmed_at TEXT;
ALTER TABLE subscribers ADD COLUMN confirm_sent_at TEXT;
UPDATE subscribers SET confirmed_at = created_at WHERE confirmed_at IS NULL;
