-- The Help Now strategy library was seeded with a "Placeholder content — pending
-- Vanshika's sign-off (NEURONESTLE_PLAN.md §7 note 5)." prefix on every body, which
-- leaked an internal doc reference into the parent app UI. The guidance after that
-- prefix was already real copy, so this strips the prefix from the rows that still
-- have it; re-runnable (the WHERE guard makes it a no-op on an already-fixed row).

UPDATE "strategies"
SET "body" = 'Invite the child to stand, stretch, or walk to a quiet spot for up to 2 minutes before resuming the activity.'
WHERE "title" = 'Offer a 2-minute movement break' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Offer ear defenders ahead of a scheduled test and let the child choose a quieter space to wait in if the alarm is unscheduled.'
WHERE "title" = 'Reduce sensory input during a fire-alarm test' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Set a visible timer for 5 minutes before the transition and narrate what happens next in one short sentence.'
WHERE "title" = 'Use a visual timer for transitions' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Replace "what do you want to do?" with a board showing 2-3 pictured options to choose from.'
WHERE "title" = 'Offer a choice board instead of an open question' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Say what you see ("you look frustrated"), wait, then offer one calm next step ("let''s take three breaths together").'
WHERE "title" = 'Name the feeling, then the plan' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Agree on a specific low-stimulation spot in advance so the child can go there without asking when things feel like too much.'
WHERE "title" = 'Offer a quiet, dimly-lit retreat space' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Show a simple "now" and "next" card pair instead of describing the plan verbally.'
WHERE "title" = 'Use a now-and-next board' AND "body" LIKE 'Placeholder content%';

UPDATE "strategies"
SET "body" = 'Count to five silently before responding to a "no" — this gives the child room to self-correct and avoids an escalation loop.'
WHERE "title" = 'Pause before responding to a refusal' AND "body" LIKE 'Placeholder content%';
