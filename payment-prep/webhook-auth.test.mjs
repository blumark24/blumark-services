import test from 'node:test';
import assert from 'node:assert/strict';
import {authenticateWebhook} from './webhook-auth.mjs';
const secret = 'a'.repeat(32); // synthetic fixture only
 test('valid synthetic secret',()=>assert.equal(authenticateWebhook(secret,secret),true));
 test('reject incorrect secret',()=>assert.equal(authenticateWebhook('b'.repeat(32),secret),false));
 test('reject absent or malformed headers',()=>{for(const v of [null,undefined,[],{},42,'']) assert.equal(authenticateWebhook(v,secret),false);});
 test('reject weak or missing configuration',()=>{for(const v of [null,undefined,'short','']) assert.equal(authenticateWebhook(v,v),false);});
 test('reject oversized values',()=>{const v='a'.repeat(1025);assert.equal(authenticateWebhook(v,secret),false);assert.equal(authenticateWebhook(v,v),false);});
