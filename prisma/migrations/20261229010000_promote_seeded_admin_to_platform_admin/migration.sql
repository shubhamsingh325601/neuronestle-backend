-- The seeded admin@neuronest.local account was originally bootstrapped with the
-- legacy Role.ADMIN value. Route-level permission guards treat ADMIN and
-- PLATFORM_ADMIN identically, but service-level ownership checks (invite school
-- member, add school member, create school child) only recognize PLATFORM_ADMIN,
-- so this account 403s on those actions. prisma/seed.ts was fixed to bootstrap as
-- PLATFORM_ADMIN going forward (see commit "fix(seed): bootstrap admin as
-- PLATFORM_ADMIN instead of legacy ADMIN"), but that only takes effect on the next
-- seed run. This migration flips the already-seeded row directly so the fix
-- reaches production without re-running the full seed script. Guarded by the
-- role check so re-running this migration after it has already applied is a no-op.
UPDATE "users"
SET "role" = 'PLATFORM_ADMIN'
WHERE "email" = 'admin@neuronest.local' AND "role" = 'ADMIN';
