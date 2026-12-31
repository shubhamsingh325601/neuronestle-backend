-- The seeded admin@neuronest.local account was promoted ADMIN -> PLATFORM_ADMIN by
-- migrations 20261229010000/20261229020000, confirmed live at the time. As of 2026-12-31
-- it was observed back on legacy ADMIN with no corresponding commit reverting it and no
-- app code that writes this row outside prisma/seed.ts (which bootstraps PLATFORM_ADMIN on
-- both its create/update branches) or this migration's own guarded UPDATE. Cause not found;
-- see also src/common/bootstrap/ensure-platform-admin.ts, a startup self-heal added as a
-- second line of defence. Guarded and idempotent, same as the two originals.
UPDATE "users"
SET "role" = 'PLATFORM_ADMIN'::"Role"
WHERE "email" = 'admin@neuronest.local' AND "role" = 'ADMIN'::"Role";
