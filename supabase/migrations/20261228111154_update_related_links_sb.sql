-- Add a link to the new SEO basics post from the technical SEO guide.

UPDATE emplay_hp.blog_posts
SET
  content = $seotechnicaloptimizationguide$## SEO内部対策とは

SEO内部対策（オンページSEO/テクニカルSEO）とは、自社サイト内部の構造やコードを最適化し、検索エンジンに正しく評価されるようにする施策です。外部対策（被リンク獲得）と並ぶSEOの重要な柱となります。

### 内部対策と外部対策の違い

| 項目 | 内部対策 | 外部対策 |
|------|---------|---------|
| 対象 | 自社サイト内 | 自社サイト外 |
| 主な施策 | タグ最適化、表示速度改善 | 被リンク獲得、サイテーション |
| コントロール | 自社でコントロール可能 | 他者の行動に依存 |
| 効果の出方 | 比較的早い | 時間がかかる |

### 内部対策が重要な理由

1. **クロール効率の向上**: 検索エンジンがサイトを正しく理解できる
2. **インデックス最適化**: 重要なページが確実にインデックスされる
3. **ランキング要因への対応**: Core Web Vitals等の評価向上
4. **ユーザー体験の改善**: 表示速度やモバイル対応はUXにも直結

---

## サイト構造の最適化

検索エンジンがサイトを効率的にクロールし、理解できる構造を設計します。

### 理想的なサイト構造

```
トップページ
  ├── カテゴリA
  │   ├── 記事A-1
  │   ├── 記事A-2
  │   └── 記事A-3
  ├── カテゴリB
  │   ├── 記事B-1
  │   └── 記事B-2
  └── カテゴリC
      ├── 記事C-1
      └── 記事C-2
```

**ポイント**
- 階層は3〜4階層以内に収める
- すべてのページに3クリック以内でアクセス可能に
- 関連するページは同じカテゴリにまとめる

### URL設計のベストプラクティス

**良いURL**
```
https://example.com/blog/seo-guide/
https://example.com/products/category/item-name/
```

**避けるべきURL**
```
https://example.com/page?id=12345
https://example.com/blog/2025/01/24/post/
```

**URLの原則**
- 短く、わかりやすく
- キーワードを含める
- ハイフン（-）で単語を区切る
- 小文字を使用
- 日本語URLは避ける（英語または英数字）

### パンくずリストの設置

ユーザーと検索エンジンの両方にサイト構造を伝えます。

```
ホーム > ブログ > マーケティング > SEO内部対策ガイド
```

構造化データ（BreadcrumbList）も併せて実装しましょう。

---

## タイトルタグの最適化

タイトルタグはSEOで最も重要な要素の一つです。

### タイトルタグの基本ルール

| ルール | 詳細 |
|--------|------|
| 文字数 | 30〜35文字（PC）/ 30文字以内（スマホ） |
| キーワード | 重要なキーワードは前半に |
| ユニーク | ページごとに固有のタイトル |
| クリック誘導 | ユーザーがクリックしたくなる表現 |

### 効果的なタイトルの構成パターン

**パターン1：キーワード + ベネフィット**
```
SEO内部対策の基本｜検索順位を上げる15の施策
```

**パターン2：数字 + キーワード + 年**
```
【2025年最新】SEO内部対策チェックリスト30項目
```

**パターン3：How to形式**
```
SEO内部対策のやり方｜初心者でも今日から始められる方法
```

### NGなタイトル例

```
❌ 「ホーム」「トップページ」
❌ 同じタイトルが複数ページで使われている
❌ キーワードの詰め込み
❌ 60文字を超える長いタイトル
```

---

## メタディスクリプションの最適化

検索結果に表示されるスニペットのテキストです。直接のランキング要因ではありませんが、クリック率に大きく影響します。

### メタディスクリプションの基本

| 項目 | 推奨 |
|------|------|
| 文字数 | 120〜140文字 |
| 内容 | ページの要約 + 行動喚起 |
| キーワード | 自然に含める（検索結果で太字表示） |

### 効果的なメタディスクリプションの例

```
【例1】
SEO内部対策の基本から実践までを徹底解説。
タイトルタグの書き方、サイト構造の設計、
Core Web Vitals対策など、すぐに実践できる
施策を15項目紹介します。

【例2】
検索順位が上がらない原因は内部対策にあるかも？
この記事では、初心者でも実践できるSEO内部対策の
基本を図解付きで解説。チェックリスト付き。
```

---

## 見出しタグ（H1〜H6）の最適化

見出しタグはページの構造を検索エンジンに伝える重要な要素です。

### 見出しタグの階層ルール

```html
<h1>記事タイトル（1ページに1つ）</h1>
  <h2>大見出し1</h2>
    <h3>中見出し1-1</h3>
    <h3>中見出し1-2</h3>
  <h2>大見出し2</h2>
    <h3>中見出し2-1</h3>
      <h4>小見出し2-1-1</h4>
```

### 見出しタグのベストプラクティス

1. **H1は1ページに1つ**
2. **階層を飛ばさない**（H2の次にH4はNG）
3. **キーワードを自然に含める**
4. **ユーザーが読みやすい見出しに**
5. **デザイン目的で使わない**（CSSで対応）

---

## 画像の最適化

画像もSEOの重要な要素です。適切に最適化することで、画像検索からの流入も期待できます。

### 画像SEOのチェックリスト

| 項目 | 対策 |
|------|------|
| ファイル名 | 内容がわかる英語名（例：seo-checklist.jpg） |
| alt属性 | 画像の内容を説明するテキスト |
| ファイルサイズ | 圧縮して軽量化（200KB以下推奨） |
| フォーマット | WebP推奨（JPEG、PNGも可） |
| 遅延読み込み | loading="lazy"の設定 |

### alt属性の書き方

```html
<!-- 良い例 -->
<img src="seo-structure.png" alt="SEO内部対策のサイト構造設計図">

<!-- 悪い例 -->
<img src="image001.png" alt="">
<img src="photo.jpg" alt="画像 SEO キーワード 対策">
```

---

## Core Web Vitals対策

GoogleがランキングG要因として使用するユーザー体験指標です。

### 3つの指標

| 指標 | 正式名称 | 目標値 | 意味 |
|------|---------|--------|------|
| LCP | Largest Contentful Paint | 2.5秒以内 | 最大コンテンツの表示時間 |
| INP | Interaction to Next Paint | 200ms以内 | インタラクションの応答性 |
| CLS | Cumulative Layout Shift | 0.1以下 | レイアウトのズレ |

### LCP改善の施策

```
□ サーバーレスポンスタイムの改善
□ レンダリングを妨げるリソースの削除
□ 画像の最適化（サイズ、フォーマット）
□ CSSの最適化（Critical CSS）
□ JavaScriptの遅延読み込み
□ CDNの活用
```

### INP改善の施策

```
□ 長いJavaScriptタスクの分割
□ 不要なJavaScriptの削除
□ サードパーティスクリプトの最適化
□ メインスレッドのブロック回避
```

### CLS改善の施策

```
□ 画像・動画のサイズ指定（width/height）
□ 広告枠のサイズ予約
□ Webフォントの最適化（font-display: swap）
□ 動的コンテンツの挿入位置を固定
```

### 計測ツール

- **PageSpeed Insights**: https://pagespeed.web.dev/
- **Lighthouse**: Chrome DevTools内
- **Search Console**: Core Web Vitalsレポート

---

## モバイル対応（モバイルフレンドリー）

Googleはモバイルファーストインデックスを採用しており、モバイル対応は必須です。

### モバイル対応のチェックリスト

```
□ レスポンシブデザインを採用
□ ビューポートの設定
  <meta name="viewport" content="width=device-width, initial-scale=1">
□ タップターゲットのサイズ（48px以上）
□ フォントサイズ（16px以上）
□ コンテンツが画面幅をはみ出さない
□ Flash等のモバイル非対応技術を使わない
```

### モバイルフレンドリーテスト

Google Search Consoleの「モバイルユーザビリティ」レポートで確認できます。

---

## 内部リンクの最適化

内部リンクは、サイト内のページ同士をつなぎ、SEO評価を分配する役割があります。

### 内部リンクの効果

- クローラーの巡回を促進
- ページ間の関連性を伝える
- 重要なページへの評価を集中
- ユーザーの回遊率向上

### 内部リンクのベストプラクティス

1. **アンカーテキストにキーワードを含める**
```html
<!-- 良い例 -->
<a href="/seo-guide/">SEO内部対策ガイド</a>

<!-- 悪い例 -->
<a href="/seo-guide/">こちら</a>
```

2. **関連性の高いページ同士をリンク**

3. **重要なページへのリンクを増やす**

4. **リンク切れを定期的にチェック**

---

## 構造化データ（Schema.org）の実装

構造化データは、ページの内容の意味を、決まった形式で検索エンジンに伝える書き方です。Googleが対応している種類では、条件を満たすとリッチリザルト（検索結果の特別な表示）の対象になります。ただし、表示するかどうかはGoogleが決めるため、入れれば必ず表示されるわけではありません。

### 主な構造化データの種類

| タイプ | 用途 | 検索での使われ方の例 |
|--------|------|---------------|
| Article | 記事 | 記事の題名や、大きめの画像の表示に使われる |
| Product | 商品 | 価格、在庫、レビューなどの表示に使われる |
| LocalBusiness | 店舗 | 営業時間、評価、道案内などの情報として使われる |
| BreadcrumbList | パンくず | サイトの中でのページの位置を示す（パソコンの検索結果のみ） |

FAQ（FAQPage）とHowToのリッチリザルトは、Google検索では表示が終わっています。HowToは2023年9月13日にパソコンでも表示されなくなり、FAQは2026年5月7日から表示されていません。これから構造化データを入れるなら、ページの内容に合う種類のうち、上の表のような今も使われているものを選んでください。種類は追加や終了で変わるので、入れる前にGoogle検索セントラルの[検索ギャラリー](https://developers.google.com/search/docs/appearance/structured-data/search-gallery?hl=ja)で最新の一覧を確かめましょう。

2026年12月時点で使える種類と終わった種類、FAQの構造化データをすでに入れている場合の扱いは、[構造化データ（JSON-LD）の入れ方｜種類の選び方とテスト方法](/blog/structured-data-json-ld-guide)で詳しく解説しています。

### 記事ページの構造化データ例

```json
{
  "@context": "https://schema.org",
  "@type": "BlogPosting",
  "headline": "SEO内部対策の基本",
  "image": ["https://www.example.com/images/article.webp"],
  "datePublished": "2026-12-25T10:00:00+09:00",
  "dateModified": "2026-12-25T10:00:00+09:00",
  "author": [{
    "@type": "Organization",
    "name": "株式会社サンプル 編集部",
    "url": "https://www.example.com/company"
  }]
}
```

### 構造化データの検証

リッチリザルト テスト（Rich Results Test）: https://search.google.com/test/rich-results

リッチリザルト テストでは、Googleのリッチリザルトに対応した種類について、エラーの有無を確かめられます。公開後は、Search ConsoleのURL検査や、[拡張機能]のレポートで状態を見ます。

---

## XMLサイトマップとrobots.txt

### XMLサイトマップ

検索エンジンにサイト内のページ一覧を伝えるファイルです。

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://example.com/</loc>
    <lastmod>2025-01-24</lastmod>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>https://example.com/blog/</loc>
    <lastmod>2025-01-24</lastmod>
    <priority>0.8</priority>
  </url>
</urlset>
```

**設置場所**: https://example.com/sitemap.xml
**Search Consoleへの登録**: サイトマップ > 新しいサイトマップの追加

### robots.txt

クローラーのアクセスを制御するファイルです。

```
User-agent: *
Allow: /
Disallow: /admin/
Disallow: /private/

Sitemap: https://example.com/sitemap.xml
```

**設置場所**: https://example.com/robots.txt

---

## SEO内部対策チェックリスト

### 基本設定
```
□ SSL（HTTPS）化
□ www有無の統一
□ 末尾スラッシュの統一
□ Search Console登録
□ Googleアナリティクス設定
```

### ページ単位の最適化
```
□ タイトルタグ（30〜35文字）
□ メタディスクリプション（120〜140文字）
□ H1タグ（1ページに1つ）
□ 見出し構造（H2→H3→H4）
□ 画像のalt属性
□ 内部リンク
```

### サイト全体の最適化
```
□ サイト構造の整理
□ パンくずリスト
□ XMLサイトマップ
□ robots.txt
□ 404ページ
□ 正規化（canonical）
```

### 表示速度・UX
```
□ Core Web Vitals対策
□ モバイルフレンドリー
□ 画像最適化
□ JavaScript/CSS最適化
```

---

## まとめ：SEO内部対策の優先順位

まずは以下の順番で対策を進めましょう。

1. **クロール・インデックスの基盤整備**
   - SSL化、サイトマップ、robots.txt

2. **ページ単位の最適化**
   - タイトル、メタディスクリプション、見出し

3. **サイト構造の整理**
   - URL設計、パンくず、内部リンク

4. **表示速度の改善**
   - Core Web Vitals対策

5. **構造化データの実装**
   - 今も使われている種類を入れ、リッチリザルトの対象にする

内部対策は一度やって終わりではなく、継続的な改善が重要です。Search ConsoleやPageSpeed Insightsを定期的に確認し、問題があれば都度対応していきましょう。

---

## 関連記事

SEOとWebマーケティングについてさらに詳しく知りたい方へ。

- [ゼロクリック検索とは？SGE・AIO時代のSEO対策](/blog/zero-click-search-seo-strategy) - 最新のSEOトレンド
- [AI Overview（SGE）時代のSEO対策](/blog/aio-llmo-seo-guide) - AI検索への対応
- [GA4の使い方完全ガイド](/blog/ga4-analytics-guide) - SEO効果の計測方法
- [BtoBコンテンツマーケティング完全ガイド](/blog/btob-content-marketing-strategy) - SEOとコンテンツ戦略
- [CMS比較2025](/blog/cms-comparison-guide) - SEOに強いCMS選び
- [表示速度の改善手順｜Core Web Vitalsの原因と対策](/blog/core-web-vitals-improvement) - Core Web Vitalsの原因特定と対策を詳しく
- [構造化データ（JSON-LD）の入れ方｜種類の選び方とテスト方法](/blog/structured-data-json-ld-guide) - 2026年時点で使える構造化データの種類と確かめ方
- [SEO対策とは｜初心者が自社でできるやり方と優先順位](/blog/seo-basics-guide) - 内部対策を含むSEO対策の全体像と優先順位

## あわせて読みたい

- [サイトリニューアルでSEO順位を落とさない移行手順](/blog/website-renewal-seo-migration) - 301リダイレクト、canonical、サイトマップの移行計画
$seotechnicaloptimizationguide$,
  updated_at = '2026-12-28 11:11:00+09'
WHERE slug = 'seo-technical-optimization-guide';
