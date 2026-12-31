import { Role } from '@prisma/client';
import { ensurePlatformAdmin } from './ensure-platform-admin';

describe('ensurePlatformAdmin', () => {
  const makeLogger = () => ({ warn: jest.fn() }) as unknown as import('nestjs-pino').Logger;

  it('promotes the seeded admin from ADMIN to PLATFORM_ADMIN and logs when it had to', async () => {
    const updateMany = jest.fn().mockResolvedValue({ count: 1 });
    const prisma = { user: { updateMany } } as unknown as import('@common/prisma/prisma.service').PrismaService;
    const logger = makeLogger();

    await ensurePlatformAdmin(prisma, logger);

    expect(updateMany).toHaveBeenCalledWith({
      where: { email: 'admin@neuronest.local', role: Role.ADMIN },
      data: { role: Role.PLATFORM_ADMIN },
    });
    expect(logger.warn).toHaveBeenCalledTimes(1);
  });

  it('is a silent no-op when the row is already PLATFORM_ADMIN', async () => {
    const updateMany = jest.fn().mockResolvedValue({ count: 0 });
    const prisma = { user: { updateMany } } as unknown as import('@common/prisma/prisma.service').PrismaService;
    const logger = makeLogger();

    await ensurePlatformAdmin(prisma, logger);

    expect(logger.warn).not.toHaveBeenCalled();
  });
});
