// Sanitized, shortened showcase excerpt.
// Names and surrounding application details were intentionally removed.

const crypto = require('crypto');

const DEFAULT_TTL_MINUTES = 10;
const MAX_ATTEMPTS = 5;

function generateNumericCode(length = 6) {
  return Array.from(
    { length },
    () => crypto.randomInt(0, 10).toString()
  ).join('');
}

function expiresAt(ttlMinutes = DEFAULT_TTL_MINUTES) {
  const boundedTtl = Math.min(Math.max(ttlMinutes, 1), 60);
  return new Date(Date.now() + boundedTtl * 60_000);
}

function hashCode(code, secret) {
  return crypto
    .createHmac('sha256', secret)
    .update(String(code).trim())
    .digest('hex');
}

function matchesCode(candidate, expectedHash, secret) {
  const actual = Buffer.from(hashCode(candidate, secret), 'hex');
  const expected = Buffer.from(expectedHash, 'hex');

  return actual.length === expected.length &&
    crypto.timingSafeEqual(actual, expected);
}

async function replaceActiveCode({
  database,
  email,
  purpose,
  codeHash,
  expiration,
}) {
  return database.transaction([
    database.authCode.consumeAll({
      email,
      purpose,
      onlyUnused: true,
    }),
    database.authCode.create({
      email,
      purpose,
      codeHash,
      expiresAt: expiration,
      attempts: 0,
    }),
  ]);
}

function canAttempt(record, now = new Date()) {
  return Boolean(
    record &&
    !record.consumedAt &&
    record.expiresAt > now &&
    record.attempts < MAX_ATTEMPTS
  );
}

module.exports = {
  generateNumericCode,
  expiresAt,
  hashCode,
  matchesCode,
  replaceActiveCode,
  canAttempt,
};
