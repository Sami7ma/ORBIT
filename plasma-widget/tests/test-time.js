#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const source = fs.readFileSync(path.join(__dirname, '../package/contents/ui/time.js'), 'utf8')
  .replace(/^\.pragma library\s*/, '');
const sandbox = {};
vm.createContext(sandbox);
vm.runInContext(source, sandbox);

const fetchedAt = 1_800_000_000_000;
const synced = sandbox.fromApiPayload({
  year: 2026, month: 11, day: 13, hour: 19, minute: 45, seconds: 30, milliSeconds: 250,
  dstActive: false
}, fetchedAt);
const wallTime = sandbox.syncedWallTime(synced, fetchedAt + 5_000, 0);
assert.equal(sandbox.timeText(wallTime, true), '19:45');
assert.equal(sandbox.timeText(wallTime, false), '7:45 PM');
assert.equal(sandbox.dateText(wallTime), 'Friday, 13 Nov');
assert.ok(Math.abs(sandbox.dayProgress(wallTime) - (19 * 3600 + 45 * 60 + 35) / 86400) < 1e-9);

const offline = sandbox.syncedWallTime(null, Date.UTC(2026, 0, 1, 0, 0), 5.5);
assert.equal(sandbox.timeText(offline, true), '05:30');
console.log('time.js tests passed');
