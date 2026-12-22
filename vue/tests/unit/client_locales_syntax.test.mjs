import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import test from 'node:test';
import { fileURLToPath } from 'node:url';
import YAML from 'yaml';
import { baseCompile } from '@intlify/message-compiler';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const localesDir = path.resolve(__dirname, '../../../config/locales');

function collectErrors(obj, prefix, file, errors) {
  for (const [key, value] of Object.entries(obj || {})) {
    const fullKey = prefix ? `${prefix}.${key}` : key;
    if (typeof value === 'string') {
      baseCompile(value, {
        onError(error) {
          errors.push(`${file} ${fullKey} (code ${error.code}): ${error.message}`);
        }
      });
    } else if (value && typeof value === 'object') {
      collectErrors(value, fullKey, file, errors);
    }
  }
}

test('every client locale string compiles cleanly with vue-i18n', () => {
  const files = fs.readdirSync(localesDir)
    .filter(file => /^client\..+\.yml$/.test(file))
    .sort();
  assert.ok(files.length > 0, 'expected client locale YAML files');

  const errors = [];
  for (const file of files) {
    const parsed = YAML.parse(fs.readFileSync(path.join(localesDir, file), 'utf8'));
    const [locale] = Object.keys(parsed);
    collectErrors(parsed[locale], '', file, errors);
  }

  assert.deepEqual(errors, []);
});
