import { createHash, timingSafeEqual } from 'node:crypto';
// Pure authentication helper; no endpoint or vendor credentials.
export function authenticateWebhook(received, expected) {
  if (typeof expected !== 'string' || Buffer.byteLength(expected) < 32 || Buffer.byteLength(expected) > 1024) return false;
  if (typeof received !== 'string' || Buffer.byteLength(received) > 1024) return false;
  const digest = value => createHash('sha256').update(value, 'utf8').digest();
  return timingSafeEqual(digest(received), digest(expected));
}
