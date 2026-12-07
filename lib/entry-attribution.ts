// 問い合わせの入口の記録（2026-12-07 追加）。
// そのタブで最初に開いたページのパスと、そのときの参照元のホスト名だけを sessionStorage に置き、
// 問い合わせの送信時に一緒に送る。クエリ文字列や参照元の URL のパスは残さない。

const STORAGE_KEY = 'emplay_entry'
const MAX_PATH_LENGTH = 200
const MAX_HOST_LENGTH = 100
// 先頭は "/"。そのあとは URL のパスに使える ASCII の文字だけ（日本語などはブラウザが % で符号化する）。
const PATH_PATTERN = /^\/[A-Za-z0-9._~%!$&'()*+,;=:@\/-]*$/
const HOST_PATTERN = /^[a-z0-9.-]+$/

export interface EntryAttribution {
  landingPage?: string
  referrerHost?: string
}

export function normalizeLandingPage(value: unknown): string | undefined {
  if (typeof value !== 'string' || value.startsWith('//')) return undefined
  const path = value.slice(0, MAX_PATH_LENGTH)
  return PATH_PATTERN.test(path) ? path : undefined
}

export function normalizeHost(value: unknown): string | undefined {
  if (typeof value !== 'string') return undefined
  const host = value.toLowerCase()
  return host.length > 0 && host.length <= MAX_HOST_LENGTH && HOST_PATTERN.test(host) ? host : undefined
}

export function referrerHostOf(referrer: unknown): string | undefined {
  if (typeof referrer !== 'string' || referrer === '') return undefined
  try {
    const url = new URL(referrer)
    return url.protocol === 'https:' || url.protocol === 'http:' ? normalizeHost(url.hostname) : undefined
  } catch {
    return undefined
  }
}

function sessionStore(): Storage | undefined {
  try {
    return typeof window === 'undefined' ? undefined : window.sessionStorage
  } catch {
    return undefined
  }
}

// そのタブで最初の1回だけ記録する。2回目以降（ページ移動・再読み込み）は何もしない。
export function recordEntry(): void {
  const store = sessionStore()
  if (!store) return
  try {
    if (store.getItem(STORAGE_KEY) !== null) return
    const entry: EntryAttribution = {
      landingPage: normalizeLandingPage(window.location.pathname),
      referrerHost: referrerHostOf(window.document.referrer),
    }
    store.setItem(STORAGE_KEY, JSON.stringify(entry))
  } catch {
    // Storage can be blocked (private modes, quotas). Attribution must never break the page or the form.
  }
}

export function readEntry(): EntryAttribution {
  const store = sessionStore()
  if (!store) return {}
  try {
    const raw = store.getItem(STORAGE_KEY)
    if (!raw) return {}
    const saved: unknown = JSON.parse(raw)
    if (!saved || typeof saved !== 'object') return {}
    const { landingPage, referrerHost } = saved as Record<string, unknown>
    return { landingPage: normalizeLandingPage(landingPage), referrerHost: normalizeHost(referrerHost) }
  } catch {
    return {}
  }
}
