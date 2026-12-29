-- The previous attempt (20261229010000) applied without a SQL error (deploy's
-- start:prod came up fine) but matched zero rows in production, so the account is
-- still stuck on legacy ADMIN. Retrying with explicit enum casts in case the bare
-- string literals weren't resolving against the "Role" enum column type the way they
-- do everywhere else in this codebase. Still guarded and idempotent.
UPDATE "users"
SET "role" = 'PLATFORM_ADMIN'::"Role"
WHERE "email" = 'admin@neuronest.local' AND "role" = 'ADMIN'::"Role";
