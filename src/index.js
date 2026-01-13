import { Hono } from 'hono'
import { serve } from '@hono/node-server'

const app = new Hono()

const stageInfo = {
  stage: process.env.BUILD_STAGE || 'unknown',
  nodeEnv: process.env.NODE_ENV || 'development'
}

app.get('/', (c) => {
  return c.json({ status: 'ok', test: 'multistage' })
})

app.get('/stage', (c) => {
  return c.json(stageInfo)
})

app.get('/health', (c) => {
  return c.json({ healthy: true })
})

const port = process.env.PORT || 8080
console.log(`Server starting on port ${port}`)
console.log(`Stage info:`, stageInfo)
serve({ fetch: app.fetch, port })
