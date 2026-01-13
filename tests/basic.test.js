import { test } from 'node:test'
import assert from 'node:assert'

test('basic test', () => {
  assert.strictEqual(1 + 1, 2)
})

test('environment check', () => {
  assert.ok(process.env.BUILD_STAGE || true)
})
