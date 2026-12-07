import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import test from 'node:test'
import vm from 'node:vm'
import ts from 'typescript'

function loadModule(name, globals = {}) {
  const code = ts.transpileModule(
    readFileSync(new URL(`../lib/${name}.ts`, import.meta.url), 'utf8'),
    { compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 } },
  ).outputText
  const warnings = []
  const context = vm.createContext({
    exports: {},
    console: { warn: (...args) => warnings.push(args) },
    ...globals,
  })
  vm.runInContext(code, context)
  return { ...context.exports, warnings }
}

test('analytics is safe without a browser', () => {
  assert.doesNotThrow(() => loadModule('analytics').trackEvent('form_submit'))
})

test('analytics initializes the data layer and clears prior attribution', () => {
  const window = {}
  loadModule('analytics', { window }).trackEvent('form_submit', { form: 'contact' })
  assert.equal(window.dataLayer.length, 1)
  const event = window.dataLayer[0]
  assert.equal(event.event, 'form_submit')
  assert.equal(event.form, 'contact')
  for (const key of ['inquiry_topic', 'landing_variant', 'acquisition_source']) {
    assert.equal(Object.hasOwn(event, key), true)
    assert.equal(event[key], undefined)
  }
})

test('analytics preserves the current inquiry attribution', () => {
  const window = { dataLayer: [] }
  loadModule('analytics', { window }).trackEvent('form_submit', {
    acquisition_source: 'chatgpt-ads', inquiry_topic: 'hp-renewal', landing_variant: 'partner',
  })
  assert.equal(window.dataLayer[0].acquisition_source, 'chatgpt-ads')
  assert.equal(window.dataLayer[0].inquiry_topic, 'hp-renewal')
  assert.equal(window.dataLayer[0].landing_variant, 'partner')
})

for (const event of ['form_view', 'form_start', 'form_submit', 'form_error', 'form_abandon']) {
  test(`${event}: a throwing GTM hook cannot interrupt the form or Pixel`, () => {
    const calls = []
    const window = {
      dataLayer: { push() { throw new Error('Synthetic GTM error') } },
      oaiq: (...args) => calls.push(args),
    }
    const analytics = loadModule('analytics', { window })
    const pixel = loadModule('openai-pixel', { window })
    assert.doesNotThrow(() => {
      analytics.trackEvent(event, { form: 'contact' })
      pixel.trackOpenAILead()
    })
    assert.equal(analytics.warnings.length, 1)
    assert.equal(calls.length, 1)
    assert.equal(calls[0][1], 'lead_created')
  })
}

test('analytics handles an inaccessible data layer', () => {
  const window = Object.defineProperty({}, 'dataLayer', { get() { throw new Error('Blocked') } })
  const analytics = loadModule('analytics', { window })
  assert.doesNotThrow(() => analytics.trackEvent('form_submit'))
  assert.equal(analytics.warnings.length, 1)
})

test('lead event uses the configured standard event and contains no form fields', () => {
  const calls = []
  const pixel = loadModule('openai-pixel', { window: { oaiq: (...args) => calls.push(args) } })
  pixel.trackOpenAILead()
  assert.equal(JSON.stringify(calls), JSON.stringify([
    ['measure', 'lead_created', { type: 'customer_action' }],
  ]))
})

test('unavailable or throwing Pixel cannot change form success', () => {
  assert.doesNotThrow(() => loadModule('openai-pixel').trackOpenAILead())
  assert.doesNotThrow(() => loadModule('openai-pixel', { window: {} }).trackOpenAILead())
  const pixel = loadModule('openai-pixel', { window: { oaiq() { throw new Error('Blocked') } } })
  assert.doesNotThrow(() => pixel.trackOpenAILead())
  assert.equal(pixel.warnings.length, 1)
})

test('consent denial is persisted and forwarded to the SDK', () => {
  const values = new Map()
  const calls = []
  const pixel = loadModule('openai-pixel', {
    window: { oaiq: (...args) => calls.push(args) },
    localStorage: { getItem: key => values.get(key), setItem: (key, value) => values.set(key, value) },
  })
  pixel.setOpenAIMeasurementConsent(false)
  assert.equal(pixel.getOpenAIMeasurementConsent(), 'denied')
  assert.equal(JSON.stringify(calls), JSON.stringify([['consent', false]]))
  pixel.setOpenAIMeasurementConsent(true)
  assert.equal(pixel.getOpenAIMeasurementConsent(), 'allowed')
})

function memoryStorage(initial = {}) {
  const data = new Map(Object.entries(initial))
  return {
    data,
    getItem: key => (data.has(key) ? data.get(key) : null),
    setItem: (key, value) => data.set(key, String(value)),
  }
}

test('entry attribution keeps only a path and a referrer host', () => {
  const entry = loadModule('entry-attribution', { URL })
  for (const path of ['/', '/contact', '/blog/php-vulnerability-response', '/blog/%E3%81%82']) {
    assert.equal(entry.normalizeLandingPage(path), path)
  }
  for (const bad of ['', 'blog', '//evil.example/x', '/a b', '/a?b=c', '/a#x', 'https://emplay.jp/', '/\u0000', '/日本語', 42, null]) {
    assert.equal(entry.normalizeLandingPage(bad), undefined, String(bad))
  }
  assert.equal(entry.normalizeLandingPage(`/${'a'.repeat(300)}`).length, 200)
  assert.equal(entry.referrerHostOf('https://www.google.com/search?q=private'), 'www.google.com')
  assert.equal(entry.referrerHostOf('https://ChatGPT.com/'), 'chatgpt.com')
  for (const bad of ['', 'not a url', 'android-app://com.google.android.gm/', 'file:///tmp/x', 'http://[::1]/', undefined]) {
    assert.equal(entry.referrerHostOf(bad), undefined, String(bad))
  }
})

test('entry attribution records the first page of the tab only once', () => {
  const sessionStorage = memoryStorage()
  const window = {
    location: { pathname: '/blog/ec-site-php-vulnerability' },
    document: { referrer: 'https://www.google.com/' },
    sessionStorage,
  }
  const entry = loadModule('entry-attribution', { window, URL })
  entry.recordEntry()
  window.location.pathname = '/contact'
  window.document.referrer = 'https://emplay.jp/blog/ec-site-php-vulnerability'
  entry.recordEntry()
  const saved = entry.readEntry()
  assert.equal(saved.landingPage, '/blog/ec-site-php-vulnerability')
  assert.equal(saved.referrerHost, 'www.google.com')
  assert.equal(sessionStorage.data.size, 1)
})

test('entry attribution treats a direct visit as no referrer', () => {
  const window = { location: { pathname: '/contact' }, document: { referrer: '' }, sessionStorage: memoryStorage() }
  const entry = loadModule('entry-attribution', { window, URL })
  entry.recordEntry()
  const saved = entry.readEntry()
  assert.equal(saved.landingPage, '/contact')
  assert.equal(saved.referrerHost, undefined)
})

test('entry attribution ignores a tampered stored value', () => {
  const sessionStorage = memoryStorage({
    emplay_entry: JSON.stringify({ landingPage: 'javascript:alert(1)', referrerHost: 'bad host' }),
  })
  const window = { location: { pathname: '/' }, document: { referrer: '' }, sessionStorage }
  const entry = loadModule('entry-attribution', { window, URL })
  const saved = entry.readEntry()
  assert.equal(saved.landingPage, undefined)
  assert.equal(saved.referrerHost, undefined)
  sessionStorage.setItem('emplay_entry', '{not json')
  assert.equal(Object.keys(entry.readEntry()).length, 0)
})

test('entry attribution is safe without a browser or storage', () => {
  const bare = loadModule('entry-attribution', { URL })
  assert.doesNotThrow(() => bare.recordEntry())
  assert.equal(Object.keys(bare.readEntry()).length, 0)
  const blockedWindow = { location: { pathname: '/' }, document: { referrer: '' } }
  Object.defineProperty(blockedWindow, 'sessionStorage', { get() { throw new Error('SecurityError') } })
  const blocked = loadModule('entry-attribution', { window: blockedWindow, URL })
  assert.doesNotThrow(() => blocked.recordEntry())
  assert.equal(Object.keys(blocked.readEntry()).length, 0)
  const fullWindow = {
    location: { pathname: '/' },
    document: { referrer: '' },
    sessionStorage: { getItem: () => null, setItem() { throw new Error('QuotaExceededError') } },
  }
  assert.doesNotThrow(() => loadModule('entry-attribution', { window: fullWindow, URL }).recordEntry())
})

test('the save function accepts what the browser sends and drops anything else', () => {
  const source = readFileSync(new URL('../supabase/functions/send-contact-email/index.ts', import.meta.url), 'utf8')
  const pattern = name => new Function(`return ${source.match(new RegExp(`const ${name} = (\\/.+\\/)\\n`))[1]}`)()
  const landing = pattern('LANDING_PAGE_PATTERN')
  const host = pattern('REFERRER_HOST_PATTERN')
  const entry = loadModule('entry-attribution', { URL })
  for (const path of ['/', '/contact', '/blog/php-vulnerability-response', '/blog/%E3%81%82', entry.normalizeLandingPage(`/${'a'.repeat(300)}`)]) {
    assert.equal(landing.test(path), true, path)
  }
  for (const bad of ['contact', '//evil.example', '/a b', '/a?b', `/${'a'.repeat(200)}`, '/\u0000']) {
    assert.equal(landing.test(bad), false, bad)
  }
  assert.equal(host.test(entry.referrerHostOf('https://www.google.com/')), true)
  for (const bad of ['', 'bad host', 'a'.repeat(101)]) assert.equal(host.test(bad), false, bad)
})
