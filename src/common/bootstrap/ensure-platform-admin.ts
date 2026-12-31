import { Role } from '@prisma/client';
import type { Logger as PinoLogger } from 'nestjs-pino';
import { PrismaService } from '@common/prisma/prisma.service';

const SEEDED_ADMIN_EMAIL = 'admin@neuronest.local';

/**
 * Defensive self-heal, run once at every boot: the seeded admin account has, on this
 * deployment, been observed reverting from PLATFORM_ADMIN back to legacy ADMIN between
 * restarts for a cause not yet found in this codebase (not `prisma/seed.ts` — it already
 * bootstraps PLATFORM_ADMIN on both its create/update branches — and not `prisma:deploy`,
 * which only applies new migrations). Rather than leave every non-PLATFORM_ADMIN
 * service-level check 403ing again after an unexplained revert, re-promote the row on
 * every startup. A no-op once the row is already correct; touches only this one email.
 */
export async function ensurePlatformAdmin(prisma: PrismaService, logger: PinoLogger): Promise<void> {
  const result = await prisma.user.updateMany({
    where: { email: SEEDED_ADMIN_EMAIL, role: Role.ADMIN },
    data: { role: Role.PLATFORM_ADMIN },
  });
  if (result.count > 0) {
    logger.warn(`Re-promoted ${SEEDED_ADMIN_EMAIL} from ADMIN to PLATFORM_ADMIN on startup (unexplained revert).`);
  }
}
