import test from 'node:test';
import assert from 'node:assert/strict';
import {quoteOrder, verifyAmount} from './order-policy.mjs';
test('START fixed server price',()=>assert.deepEqual(quoteOrder('START'),{product:'START',amountMinor:39900,currency:'SAR'}));
test('reject unknown products',()=>{for(const p of ['__proto__','constructor','start',null,399]) assert.throws(()=>quoteOrder(p));});
test('reject amount manipulation',()=>{for(const a of [39899,39901,'39900',NaN,Infinity,-39900,39900.1]) assert.equal(verifyAmount(39900,a),false);});
test('accept exact integer amount',()=>assert.equal(verifyAmount(39900,39900),true));
test('reject invalid expected amount',()=>{for(const a of [0,-1,NaN,Infinity,1.1]) assert.equal(verifyAmount(a,a),false);});
