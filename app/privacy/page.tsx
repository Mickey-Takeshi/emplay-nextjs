import type { Metadata } from 'next'
import Link from 'next/link'
import Breadcrumb from '@/components/Breadcrumb'
import OpenAIMeasurementConsent from './OpenAIMeasurementConsent'
import './Privacy.css'

export const metadata: Metadata = {
  title: 'プライバシーポリシー',
  description:
    '株式会社EMPLAYのプライバシーポリシーです。当社が取得する個人情報の利用目的、管理方法、お問い合わせ窓口についてご案内します。',
  alternates: {
    canonical: '/privacy',
  },
  openGraph: {
    title: 'プライバシーポリシー | 株式会社EMPLAY',
    description: '株式会社EMPLAYのプライバシーポリシーです。当社が取得する個人情報の利用目的、管理方法、お問い合わせ窓口についてご案内します。',
    url: '/privacy',
  },
}

export default function PrivacyPage() {
  return (
    <main className="privacy-page">
      {/* ページヘッダー */}
      <section className="privacy-header">
        <div className="container">
          <h1 className="privacy-title">プライバシーポリシー</h1>
          <p className="privacy-subtitle">PRIVACY POLICY</p>
        </div>
      </section>

      {/* パンくずリスト */}
      <Breadcrumb items={[{ label: 'プライバシーポリシー' }]} />

      <section className="section privacy-content">
        <div className="container">
          <p className="privacy-lead">
            株式会社EMPLAY（以下「当社」といいます）は、当社が提供するサービスおよび当社ウェブサイト（https://emplay.jp）における、
            ユーザーの個人情報の取り扱いについて、以下のとおりプライバシーポリシー（以下「本ポリシー」といいます）を定めます。
          </p>

          <div className="privacy-section">
            <h2>1. 事業者情報</h2>
            <p>
              名称：株式会社EMPLAY<br />
              所在地：〒150-0001 東京都渋谷区神宮前6丁目23番4号 桑野ビル2階
            </p>
          </div>

          <div className="privacy-section">
            <h2>2. 取得する個人情報</h2>
            <p>当社は、以下の情報を取得することがあります。</p>
            <ul>
              <li>氏名</li>
              <li>会社名・所属</li>
              <li>メールアドレス</li>
              <li>電話番号</li>
              <li>お問い合わせ・ご応募の内容</li>
              <li>当社のLINE公式アカウントでのやり取りに関する情報（「6. LINE公式アカウントとAIの利用について」に記載します）</li>
              <li>Cookie等により自動的に収集されるアクセス情報（閲覧ページ、ブラウザ種別、IPアドレス等）</li>
            </ul>
          </div>

          <div className="privacy-section">
            <h2>3. 個人情報の利用目的</h2>
            <p>当社は、取得した個人情報を以下の目的で利用します。</p>
            <ul>
              <li>お問い合わせへの対応・ご連絡のため</li>
              <li>LINE公式アカウントでの、AIによる自動のお返事と対応漏れの確認のため</li>
              <li>サービスのご提案、お見積りのご提示のため</li>
              <li>採用選考および応募者へのご連絡のため</li>
              <li>サービスの品質向上、ウェブサイトの改善のため</li>
              <li>法令に基づく対応のため</li>
            </ul>
          </div>

          <div className="privacy-section">
            <h2>4. 個人情報の第三者提供</h2>
            <p>
              当社は、次に掲げる場合を除き、あらかじめご本人の同意を得ることなく、個人情報を第三者に提供しません。
            </p>
            <ul>
              <li>法令に基づく場合</li>
              <li>人の生命、身体または財産の保護のために必要がある場合であって、ご本人の同意を得ることが困難であるとき</li>
              <li>国の機関もしくは地方公共団体またはその委託を受けた者が法令の定める事務を遂行することに対して協力する必要がある場合</li>
            </ul>
          </div>

          <div className="privacy-section">
            <h2>5. 個人情報の取り扱いの委託</h2>
            <p>
              当社は、利用目的の達成に必要な範囲内において、個人情報の取り扱いの全部または一部を委託する場合があります。
              この場合、委託先について適切な監督を行います。なお、当社はフォーム送信データの保管に外部クラウドサービス（Supabase）を利用しています。
              LINE公式アカウントで利用している外部サービスは、次の項に記載します。
            </p>
          </div>

          <div className="privacy-section" id="line">
            <h2>6. LINE公式アカウントとAIの利用について</h2>
            <p>
              当社のLINE公式アカウント「Lyla｜EMPLAY」では、AIアシスタント「Lyla（ライラ）」が自動でお返事します。
              お送りいただいた内容は、次のとおり取り扱います。
            </p>
            <ul>
              <li>
                保存する情報：LINEの表示名、LINEが発行する利用者の識別番号、メッセージの文章と日時、担当者に引き継ぐ用件の要約。
                画像やファイルは中身を保存せず、送られたことと、ファイルの名前を記録します。
                グループでは、当社が利用を開始したあとの、参加者全員の会話とグループ名を保存します。
              </li>
              <li>利用目的：お問い合わせへのお返事、担当者への引き継ぎ、対応漏れの確認、担当者が会話の内容を確かめるため。</li>
              <li>
                保存先：Cloudflare, Inc.（米国）のクラウドサービス。データは日本を含むアジア太平洋地域のサーバーに保存されます。
                サーバーの場所は同社の運用によって決まるため、国は特定できません。
              </li>
              <li>
                保存期間：会話と引き継ぎの記録は保存した日から180日、表示名などは最後のやり取りから180日を過ぎると、上記の保存先から削除します。
                復旧用の控えからは、その後30日以内に消えます。
                LINEで送信を取り消したメッセージは、会話の記録から削除します。ただし、引き継ぎの記録に写した内容は、180日まで残ることがあります。
              </li>
              <li>
                AIでの処理：上記の目的のため、メッセージの文章と日時、表示名、グループ名、ファイルの名前を、Anthropic, PBC（米国）のAI「Claude」に送信します。
                同社は、送信された内容をAIの学習に使わず、原則として30日以内に削除すると定めています。
              </li>
              <li>
                会話を見られる人：当社が認めた担当者に限っています。
                ただし、グループでは、参加者の求めに応じて、AIがそのグループの会話を要約してお返しすることがあります。
              </li>
              <li>
                米国の制度：米国の個人情報保護の制度は、
                <a
                  href="https://www.ppc.go.jp/files/pdf/USA_report.pdf"
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="個人情報保護委員会による米国の制度の調査結果（新しいタブで開く）"
                >
                  個人情報保護委員会の調査結果
                </a>
                をご確認ください。
              </li>
            </ul>
            <p>
              LINEのトーク画面に残る会話は、LINEヤフー株式会社の定めに従って取り扱われます。
              パスワード、クレジットカード番号、健康状態などの情報は、LINEでお送りにならないようお願いいたします。
            </p>
          </div>

          <div className="privacy-section">
            <h2>7. アクセス解析・広告効果測定ツールについて</h2>
            <p>
              当社ウェブサイトでは、Googleによるアクセス解析ツール「Googleアナリティクス」を利用しています。
              Googleアナリティクスはトラフィックデータの収集のためにCookieを使用しています。
              このトラフィックデータは匿名で収集されており、個人を特定するものではありません。
              Cookieを無効にすることで収集を拒否できますので、お使いのブラウザの設定をご確認ください。
              詳しくは
              <a
                href="https://marketingplatform.google.com/about/analytics/terms/jp/"
                target="_blank"
                rel="noopener noreferrer"
                aria-label="Googleアナリティクス利用規約（新しいタブで開く）"
              >
                Googleアナリティクス利用規約
              </a>
              をご確認ください。
            </p>
            <p>
              Google広告の効果測定では、Googleアナリティクスで計測したお問い合わせ完了等のイベントを
              Google広告へ連携することがあります。この連携にはCookieや広告クリックに関する識別子等が
              利用されますが、お問い合わせフォームに入力された氏名、メールアドレス、電話番号、本文は
              広告効果測定のイベントに含めません。詳しくは
              <a
                href="https://policies.google.com/technologies/ads?hl=ja"
                target="_blank"
                rel="noopener noreferrer"
                aria-label="Googleの広告に関するポリシー（新しいタブで開く）"
              >
                Googleの広告に関するポリシー
              </a>
              をご確認ください。
            </p>
            <p>
              また、ChatGPT広告の効果測定のため、OpenAIの「Measurement Pixel」を利用しています。
              このツールは、閲覧ページ、ブラウザ情報、IPアドレス、広告クリックに関する識別子等を取得し、
              Cookie（<code>__oppref</code>、<code>__obref</code>）を使用することがあります。
              当社は、お問い合わせフォームに入力された氏名、メールアドレス、電話番号等をMeasurement Pixelへ手動で送信せず、
              Automatic Advanced Matchingも無効にしています。
              下のボタンから今後の広告効果測定を停止できます。停止すると、Measurement Pixelが保存したCookieも削除されます。
              詳しくは
              <a
                href="https://developers.openai.com/ads/measurement-pixel"
                target="_blank"
                rel="noopener noreferrer"
                aria-label="OpenAI Measurement Pixelの説明（新しいタブで開く）"
              >
                OpenAI Measurement Pixelの説明
              </a>
              をご確認ください。
            </p>
            <OpenAIMeasurementConsent />
          </div>

          <div className="privacy-section">
            <h2>8. 個人情報の安全管理</h2>
            <p>
              当社は、個人情報の漏えい、滅失または毀損の防止その他個人情報の安全管理のために、
              必要かつ適切な措置を講じます。
            </p>
          </div>

          <div className="privacy-section">
            <h2>9. 個人情報の開示・訂正・削除</h2>
            <p>
              ご本人から個人情報の開示、訂正、追加、削除、利用停止のご要望があった場合には、
              ご本人であることを確認のうえ、法令に従い速やかに対応します。
            </p>
          </div>

          <div className="privacy-section">
            <h2>10. プライバシーポリシーの変更</h2>
            <p>
              本ポリシーの内容は、法令の改正その他必要に応じて、ユーザーに通知することなく変更することがあります。
              変更後のプライバシーポリシーは、当社ウェブサイトに掲載したときから効力を生じるものとします。
            </p>
          </div>

          <div className="privacy-section">
            <h2>11. お問い合わせ窓口</h2>
            <p>
              本ポリシーに関するお問い合わせは、
              <Link href="/contact">お問い合わせフォーム</Link>
              よりお願いいたします。
            </p>
          </div>

          <p className="privacy-date">
            制定日：2026年7月3日<br />
            最終改定日：2026年12月17日
          </p>
        </div>
      </section>
    </main>
  )
}
