// Pure order policy. No network, credentials, or production entry point.
const CATALOG = Object.freeze({ START: 39900 });
export function quoteOrder(product) {
  if (typeof product !== 'string' || !Object.hasOwn(CATALOG, product)) throw new Error('Unsupported product');
  return Object.freeze({ product, amountMinor: CATALOG[product], currency: 'SAR' });
}
export function verifyAmount(expected, received) {
  return Number.isSafeInteger(expected) && expected > 0 && Number.isSafeInteger(received) && expected === received;
}
