'use client'

import { useState, useEffect, useRef, FormEvent } from 'react'
import Link from 'next/link'
import { submitContact, ContactFormData } from '@/lib/supabase'
import { trackEvent } from '@/lib/analytics'
import { trackOpenAILead } from '@/lib/openai-pixel'
import { inquiryEventParams, type InquiryContext } from '@/lib/inquiry-context'
import { readEntry, recordEntry } from '@/lib/entry-attribution'
import Breadcrumb from '@/components/Breadcrumb'
import './Contact.css'

interface ContactContent {
  heroTitle: string
  heading: string
  description: React.ReactNode
  benefitTitle: string
  benefitText: string
  contextLabel?: string
  contextText?: string
  placeholder: string
  submitLabel: string
}

const DEFAULT_CONTENT: ContactContent = {
  heroTitle: 'お問い合わせ',
  heading: 'お気軽にご相談ください',
  description: (
    <>
      サービスに関するご質問、お見積り依頼など、お気軽にお問い合わせください。
      ご希望の方には、現状サイトの<strong>SEO/AIO無料診断レポート</strong>をお渡ししています。
    </>
  ),
  benefitTitle: 'SEO/AIO無料診断',
  benefitText: '現状サイトの診断レポートを無料でお渡しします',
  placeholder: 'ご相談内容や現在の課題をご記入ください',
  submitLabel: '無料相談を送信する',
}

const getContactContent = (context: InquiryContext): ContactContent => {
  if (context.inquiryTopic === 'wordpress-renewal') {
    return {
      heroTitle: 'WordPressサイトのご相談',
      heading: '現在の状態から一緒に整理します',
      description: (
        <>
          更新状況、管理者、サーバ、バックアップなど、分かる範囲をお聞かせください。
          改修・再構築・保守運用のどこから着手すべきかを整理します。
        </>
      ),
      benefitTitle: '保守運用も相談可能',
      benefitText: '契約時は緊急対応や継続監視を含む範囲をご案内します',
      contextLabel: '相談テーマ：WordPressサイトの見直し',
      contextText: '現状確認、改修・再構築、保守運用についてのご相談として受け付けます。',
      placeholder: '例：更新できていない期間、現在困っていること、管理会社やサーバの状況など',
      submitLabel: 'WordPressの相談を送信する',
    }
  }

  if (context.inquiryTopic === 'hp-renewal') {
    return {
      heroTitle: 'ホームページ刷新のご相談',
      heading: '目的と優先順位から一緒に整理します',
      description: (
        <>
          現在のサイト、リニューアルしたい背景、問い合わせや更新体制の課題をお聞かせください。
          必要な制作範囲と進め方をご案内します。
        </>
      ),
      benefitTitle: '現状サイトを確認',
      benefitText: '構成・導線・更新体制の主な論点を整理します',
      contextLabel: '相談テーマ：ホームページリニューアル',
      contextText: '構成、デザイン、更新体制、問い合わせ導線についてのご相談として受け付けます。',
      placeholder: '例：リニューアルの目的、現在困っていること、希望時期や必要な機能など',
      submitLabel: 'リニューアル相談を送信する',
    }
  }

  return DEFAULT_CONTENT
}

export default function ContactClient({ context }: { context: InquiryContext }) {
  const content = getContactContent(context)
  const attributionParams = inquiryEventParams(context)
  const [formData, setFormData] = useState<ContactFormData>({
    name: '',
    email: '',
    company: '',
    phone: '',
    message: '',
  })
  const [honeypot, setHoneypot] = useState('')
  const [isSubmitting, setIsSubmitting] = useState(false)
  const [submitStatus, setSubmitStatus] = useState<'idle' | 'success' | 'error'>('idle')
  const [errorMessage, setErrorMessage] = useState('')
  const startedRef = useRef(false)
  const dirtyRef = useRef(false)
  const submittingRef = useRef(false)
  const submittedRef = useRef(false)
  const abandonTrackedRef = useRef(false)
  const statusRef = useRef<HTMLDivElement>(null)

  // フォーム表示イベント（ファネル計測の起点）
  useEffect(() => {
    trackEvent('form_view', { form: 'contact', ...inquiryEventParams(context) })
  }, [context.acquisitionSource, context.inquiryTopic, context.landingVariant])

  useEffect(() => {
    if (submitStatus !== 'idle') statusRef.current?.focus()
  }, [submitStatus])

  // beforeunloadは確認表示だけに使い、離脱確定後またはSPA遷移時にだけ計測する。
  useEffect(() => {
    const trackAbandon = (reason: 'pagehide' | 'route_change') => {
      if (!dirtyRef.current || submittedRef.current || abandonTrackedRef.current) return

      abandonTrackedRef.current = true
      trackEvent('form_abandon', {
        form: 'contact',
        reason,
        ...inquiryEventParams(context),
      })
    }

    const handleBeforeUnload = (event: BeforeUnloadEvent) => {
      if (!dirtyRef.current || submittedRef.current) return

      event.preventDefault()
      event.returnValue = ''
    }
    const handlePageHide = () => trackAbandon('pagehide')

    window.addEventListener('beforeunload', handleBeforeUnload)
    window.addEventListener('pagehide', handlePageHide)
    return () => {
      window.removeEventListener('beforeunload', handleBeforeUnload)
      window.removeEventListener('pagehide', handlePageHide)
      trackAbandon('route_change')
    }
  }, [context.acquisitionSource, context.inquiryTopic, context.landingVariant])

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement>) => {
    const { name, value } = e.target
    // 最初の入力時に1回だけ form_start を送る
    if (!startedRef.current) {
      startedRef.current = true
      trackEvent('form_start', { form: 'contact', ...attributionParams })
    }
    setFormData((prev) => {
      const next = { ...prev, [name]: value }
      dirtyRef.current = Object.values(next).some((fieldValue) => fieldValue.trim().length > 0)
      return next
    })
  }

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    if (submittingRef.current || submittedRef.current) return

    submittingRef.current = true
    setIsSubmitting(true)
    setSubmitStatus('idle')
    setErrorMessage('')

    try {
      if (honeypot) {
        submittedRef.current = true
        dirtyRef.current = false
        setSubmitStatus('success')
        setFormData({ name: '', email: '', company: '', phone: '', message: '' })
        return
      }

      // そのタブで最初に開いたページと参照元（lib/entry-attribution.ts）。取れなければ送らない。
      recordEntry()
      const entry = readEntry()
      await submitContact({
        ...formData,
        source: 'hp',
        acquisition_source: context.acquisitionSource,
        inquiry_topic: context.inquiryTopic,
        landing_variant: context.landingVariant,
        landing_page: entry.landingPage,
        referrer_host: entry.referrerHost,
      })
      submittedRef.current = true
      dirtyRef.current = false
      setSubmitStatus('success')
      trackEvent('form_submit', { form: 'contact', ...attributionParams })
      trackOpenAILead()
      setFormData({ name: '', email: '', company: '', phone: '', message: '' })
    } catch (error) {
      setSubmitStatus('error')
      trackEvent('form_error', { form: 'contact', ...attributionParams })
      console.error('Contact form submission failed:', error)
      setErrorMessage(
        '送信に失敗しました。時間をおいて再度お試しいただくか、解決しない場合はお手数ですがメールにてご連絡ください。'
      )
    } finally {
      submittingRef.current = false
      setIsSubmitting(false)
    }
  }

  return (
    <main className="contact-page">
      {/* ヒーロー */}
      <header className="contact-hero">
        <div className="contact-hero-bg" aria-hidden="true"></div>
        <div className="contact-hero-content">
          <p className="contact-hero-label">CONTACT</p>
          <h1 className="contact-hero-title">{content.heroTitle}</h1>
        </div>
      </header>

      <Breadcrumb items={[{ label: content.heroTitle }]} />

      {/* 2カラムレイアウト */}
      <section className="contact-main">
        <div className="container">
          <div className="contact-grid">
            {/* 左カラム：情報 */}
            <div className="contact-info">
              <h2 className="contact-info-heading">{content.heading}</h2>
              <p className="contact-info-text">
                {content.description}
              </p>

              <div className="contact-info-items">
                <div className="contact-info-item">
                  <div className="contact-info-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5">
                      <path d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                    </svg>
                  </div>
                  <div>
                    <h3>対応時間</h3>
                    <p>平日 10:00 - 18:00</p>
                  </div>
                </div>
                <div className="contact-info-item">
                  <div className="contact-info-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5">
                      <path d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                    </svg>
                  </div>
                  <div>
                    <h3>返信目安</h3>
                    <p>通常1営業日以内</p>
                  </div>
                </div>
                <div className="contact-info-item">
                  <div className="contact-info-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5">
                      <path d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                    </svg>
                  </div>
                  <div>
                    <h3>相談無料</h3>
                    <p>初回相談は無料です</p>
                  </div>
                </div>
                <div className="contact-info-item">
                  <div className="contact-info-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5">
                      <path d="M9 17v-2a2 2 0 012-2h2a2 2 0 012 2v2m-8 4h10a2 2 0 002-2V7a2 2 0 00-2-2h-3l-2-2H9L7 5H5a2 2 0 00-2 2v12a2 2 0 002 2h2z"/>
                      <path d="M9 13h6M9 9h4"/>
                    </svg>
                  </div>
                  <div>
                    <h3>{content.benefitTitle}</h3>
                    <p>{content.benefitText}</p>
                  </div>
                </div>
              </div>

              {/* お問い合わせ後の流れ */}
              <div className="contact-flow">
                <h3 className="contact-flow-title">お問い合わせ後の流れ</h3>
                <ol className="contact-flow-steps">
                  <li>
                    <span className="contact-flow-num">1</span>
                    <span className="contact-flow-text"><strong>ご返信</strong>／担当者が内容を確認し、1営業日以内にご連絡します</span>
                  </li>
                  <li>
                    <span className="contact-flow-num">2</span>
                    <span className="contact-flow-text"><strong>ヒアリング</strong>／オンライン等で課題・ご要望をお伺いします</span>
                  </li>
                  <li>
                    <span className="contact-flow-num">3</span>
                    <span className="contact-flow-text"><strong>ご提案</strong>／最適なプランとお見積りをご提示します</span>
                  </li>
                </ol>
              </div>
            </div>

            {/* 右カラム：フォーム */}
            <div className="contact-form-wrapper">
              {submitStatus === 'success' ? (
                <div className="submit-success" ref={statusRef} role="status" aria-live="polite" tabIndex={-1}>
                  <div className="success-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                      <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14" />
                      <polyline points="22 4 12 14.01 9 11.01" />
                    </svg>
                  </div>
                  <h2>送信が完了しました</h2>
                  <p>
                    お問い合わせありがとうございます。<br />
                    内容を確認のうえ、<strong>通常1営業日以内</strong>に担当者よりご連絡いたします。
                  </p>
                  <p className="submit-success-sub">ご返信までの間、こちらもご覧ください。</p>
                  <div className="submit-success-links">
                    <Link href="/service">サービス一覧を見る</Link>
                    <Link href="/blog">お役立ち記事を読む</Link>
                    <Link href="/company">会社概要を見る</Link>
                  </div>
                </div>
              ) : (
                <form className="contact-form" onSubmit={handleSubmit} aria-busy={isSubmitting}>
                  {content.contextLabel && (
                    <div className="contact-context" role="note">
                      <p className="contact-context-label">{content.contextLabel}</p>
                      <p>{content.contextText}</p>
                    </div>
                  )}
                  <p className="form-note" id="contact-required-note"><span className="required-mark" aria-hidden="true">*</span> は必須項目です</p>

                  <div className="form-group">
                    <label htmlFor="name" className="form-label">
                      お名前<span className="required-mark" aria-hidden="true">*</span>
                    </label>
                    <input type="text" id="name" name="name" value={formData.name} onChange={handleChange} required autoComplete="name" maxLength={100} className="form-input" placeholder="山田 太郎" />
                  </div>

                  <div className="form-group">
                    <label htmlFor="email" className="form-label">
                      メールアドレス<span className="required-mark" aria-hidden="true">*</span>
                    </label>
                    <input type="email" id="email" name="email" value={formData.email} onChange={handleChange} required autoComplete="email" maxLength={254} spellCheck={false} className="form-input" placeholder="example@email.com" />
                  </div>

                  <div className="form-row">
                    <div className="form-group">
                      <label htmlFor="company" className="form-label">会社名</label>
                      <input type="text" id="company" name="company" value={formData.company} onChange={handleChange} autoComplete="organization" maxLength={150} className="form-input" placeholder="株式会社〇〇" />
                    </div>
                    <div className="form-group">
                      <label htmlFor="phone" className="form-label">電話番号</label>
                      <input type="tel" id="phone" name="phone" value={formData.phone} onChange={handleChange} autoComplete="tel" inputMode="tel" maxLength={30} className="form-input" placeholder="03-1234-5678" />
                    </div>
                  </div>

                  <div className="form-group">
                    <label htmlFor="message" className="form-label">
                      お問い合わせ内容<span className="required-mark" aria-hidden="true">*</span>
                    </label>
                    <textarea id="message" name="message" value={formData.message} onChange={handleChange} required minLength={10} maxLength={3000} className="form-textarea" rows={5} placeholder={content.placeholder} />
                  </div>

                  {/* ハニーポット */}
                  <div style={{ position: 'absolute', left: '-9999px', opacity: 0, height: 0, overflow: 'hidden' }} aria-hidden="true">
                    <label htmlFor="website">Website</label>
                    <input type="text" id="website" name="website" value={honeypot} onChange={(e) => setHoneypot(e.target.value)} tabIndex={-1} autoComplete="off" />
                  </div>

                  {submitStatus === 'error' && (
                    <div className="form-error" ref={statusRef} role="alert" tabIndex={-1}>
                      <p>{errorMessage || '送信中にエラーが発生しました。もう一度お試しください。'}</p>
                    </div>
                  )}

                  <div className="form-actions">
                    <p className="form-consent">
                      <Link href="/privacy">プライバシーポリシー</Link>
                      に同意の上、送信してください。
                    </p>
                    <p className="form-actions-note">初回相談は無料・通常1営業日以内に返信／無理な営業はいたしません</p>
                    <button type="submit" className="btn btn-primary btn-large form-submit-btn" disabled={isSubmitting}>
                      {isSubmitting ? '送信中...' : content.submitLabel}
                    </button>
                  </div>
                </form>
              )}
            </div>
          </div>
        </div>
      </section>
    </main>
  )
}
