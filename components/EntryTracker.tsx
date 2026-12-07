'use client'

import { useEffect } from 'react'
import { recordEntry } from '@/lib/entry-attribution'

// そのタブで最初に開いたページと参照元を残す（問い合わせの入口の計測。lib/entry-attribution.ts）。
export default function EntryTracker() {
  useEffect(() => {
    recordEntry()
  }, [])

  return null
}
