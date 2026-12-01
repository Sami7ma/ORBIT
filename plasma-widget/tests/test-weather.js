#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const source = fs.readFileSync(path.join(__dirname, '../package/contents/ui/weather.js'), 'utf8')
  .replace(/^\.pragma library\s*/, '');
const sandbox = {};
vm.createContext(sandbox);
vm.runInContext(source, sandbox);

assert.equal(sandbox.description(0), 'Clear sky');
assert.equal(sandbox.description(45), 'Fog');
assert.equal(sandbox.description(61), 'Rain');
assert.equal(sandbox.description(73), 'Snow');
assert.equal(sandbox.description(95), 'Thunderstorm');
assert.equal(sandbox.description(999), 'Conditions unavailable');

assert.equal(sandbox.symbol(0, true), '☀');
assert.equal(sandbox.symbol(0, false), '☾');
assert.equal(sandbox.symbol(3, true), '☁');
assert.equal(sandbox.symbol(65, false), '☂');
assert.equal(sandbox.symbol(75, true), '❄');
assert.equal(sandbox.symbol(95, true), 'ϟ');
assert.equal(sandbox.symbol(-1, true), '·');
assert.equal(sandbox.symbol(4, true), '·');

console.log('weather.js tests passed');
