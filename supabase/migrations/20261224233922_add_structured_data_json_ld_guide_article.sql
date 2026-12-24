-- Add blog post: how to add structured data with JSON-LD, supported and retired
-- rich result types as of December 2026, examples, guidelines and testing.

INSERT INTO emplay_hp.blog_posts (title, slug, excerpt, content, thumbnail, category, published_at, updated_at)
SELECT
  '構造化データ（JSON-LD）の入れ方｜種類の選び方とテスト方法',
  'structured-data-json-ld-guide',
  '構造化データをJSON-LDで入れる方法を、Google検索の2026年12月時点の対応状況に沿って解説します。FAQのリッチリザルトの終了を含む、使える種類と終わった種類、サイト別の選び方、書き方の例、ガイドライン、リッチリザルトテストとSearch Consoleでの確かめ方がわかります。',
  $structureddatajsonldguide$「構造化データを入れたほうがよいと聞いたけれど、何をどう書けばよいのか分からない」「以前入れたFAQの構造化データは、今も意味があるのか」と迷っていないでしょうか。構造化データは、ページに書かれている内容の意味を、決まった形式で検索エンジンに伝えるための書き方です。条件を満たすと、パンくずリストやレビューの評価などが付いた「リッチリザルト」として検索結果に表示される対象になります。

結論から言うと、書き方はGoogleが勧めるJSON-LDを使い、ページに見えている内容に合う種類だけを入れてください。会社のサイトなら組織（Organization）、店舗や事務所ならローカルビジネス（LocalBusiness）、記事ならArticle、パンくずリストならBreadcrumbListが基本です。一方、FAQのリッチリザルトは2026年5月7日から、HowToのリッチリザルトは2023年9月から、Google検索に表示されていません。入れたらリッチリザルトテストで確かめ、公開後はSearch Consoleで状態を見ます。

この記事では、構造化データの仕組み、2026年12月時点で使える種類と終わった種類、サイト別の選び方、JSON-LDの書き方の例、守るべきガイドライン、テストと公開後の確かめ方を解説します。

## 構造化データとは｜ページの意味を検索エンジンに伝える書き方

人がホームページを見れば、「これは会社の名前」「これは住所」「これは記事の公開日」とすぐに分かります。しかし、検索エンジンは文字の並びから意味を推し量る必要があります。構造化データは、「この文字列は会社名」「この日付は記事の公開日」というように、内容に意味のラベルを付けて伝える書き方です。

Googleは、構造化データを使ってページの内容を理解し、条件を満たすページを、より目立つ見た目の検索結果（リッチリザルト）で表示します。たとえば、パンくずリストの表示、レビューの評価、イベントの日時、求人の情報などです。

ラベルの言葉には、主にschema.orgという共通の語彙を使います。ただし、Googleは、Google検索での扱いについてはschema.orgの説明ではなく、Google検索セントラルの資料を正とするよう案内しています。schema.orgに載っている項目でも、Google検索が使わないものがあるためです。

先に知っておきたいのは、構造化データを入れても、リッチリザルトの表示は保証されないことです。Googleは、リッチリザルトテストで正しいと判定されたマークアップでも、検索結果に表示されるとは限らないと明記しています。表示するかどうかは、検索した人や状況に合わせてGoogleが決めます。また、Googleの資料は構造化データを、ページの理解とリッチリザルトの対象になるための手段として説明しており、入れれば順位が上がるとは書いていません。

## JSON-LD・microdata・RDFaの違い｜JSON-LDを勧める理由

Google検索が対応している構造化データの書き方は、JSON-LD、microdata、RDFaの3つです。正しく書かれていれば、Googleにとってはどれも同じように扱われます。そのうえでGoogleは、JSON-LDを勧めています。導入と保守がいちばん簡単で、規模が大きくなっても誤りが起きにくいためです。

| 書き方 | 書く場所 | 特徴 |
|---|---|---|
| JSON-LD | `<script type="application/ld+json">` の中に、まとめて書く | 画面に表示するHTMLと分かれているので、デザインを変えても壊れにくく、直しやすい |
| microdata | 画面に表示するHTMLのタグに、属性として書き込む | 表示している内容と結び付いているが、HTMLを変えると一緒に直す必要がある |
| RDFa | 画面に表示するHTMLのタグに、属性として書き込む | microdataと同じく、HTMLと一緒に管理する |

JSON-LDは、ページの `<head>` か `<body>` のどちらに置いてもかまいません。表示用のHTMLと混ざらないので、入れ子になった情報（会社の中に住所や連絡先がある、など）も書きやすくなります。

古いサイトでは、data-vocabulary.orgという語彙で書かれた構造化データが残っていることがあります。Googleは、この書き方をリッチリザルトの対象にしていません。見つけたら、schema.orgの語彙を使ったJSON-LDに置き換えてください。

## 2026年12月時点で使える種類と、終わった種類

Google検索が対応している構造化データの種類は、Google検索セントラルの「検索ギャラリー」に一覧があります。種類は追加や終了で変わるので、入れる前に必ず最新の一覧を確かめてください。中小企業のサイトで使うことが多いのは、次のような種類です。

| 種類（英語名） | 主な使いどころ | 検索での使われ方の例 |
|---|---|---|
| Organization | 会社・団体の情報 | 会社の名前、ロゴ、連絡先などをGoogleに伝える |
| Local business | 店舗・事務所・教室など地域の事業 | 営業時間、評価、道案内などの情報として使われる |
| Article | ニュース、ブログ、コラムの記事 | 記事の題名や、大きめの画像の表示に使われる |
| Breadcrumb | パンくずリスト | サイトの中でのページの位置を示す（パソコンの検索結果のみ） |
| Product | 商品のページ | 価格、在庫、レビューなどの表示に使われる |
| Review snippet | レビュー・評価 | 評価の星などの表示に使われる |
| Event | イベント・セミナー | 日時や場所の一覧に使われる |
| Job posting | 求人 | Googleの求人検索に使われる |
| Video | 動画 | 動画の検索結果などに使われる |

パンくずリストの表示は、2025年1月の変更で、パソコンの検索結果だけになりました。スマホの検索結果には表示されません。

一方、次の種類は、Google検索での表示が終わっています。過去に入れたままのサイトもあるので、状態を知っておきましょう。

| 種類 | 状態 | 時期 |
|---|---|---|
| HowTo（手順） | リッチリザルトの表示が終了し、資料も削除された | 2023年9月13日からパソコンでも表示されなくなった |
| FAQ（よくある質問） | リッチリザルトの表示が終了し、資料も削除された | 2026年5月7日から表示されなくなり、6月に資料が削除された |
| Course info、Estimated salary、Learning video、Special announcement、Vehicle listing | 段階的に終了し、資料が削除された | 2025年6月に告知され、9月に資料が削除された |
| Practice problem | 資料が削除された | 2026年1月 |

ClaimReview（ファクトチェック）も、2025年6月に段階的な終了の対象として告知されました。ただし、2026年12月時点でも資料は残っています。使う場合は、最新の資料で扱いを確かめてください。

FAQのリッチリザルトは、2023年8月から、よく知られた信頼できる政府や医療のサイトに表示が限られていました。それが2026年5月に、すべてのサイトで終わったことになります。FAQの構造化データを残すかどうかは、後の節で説明します。

## サイトの種類別｜入れる構造化データの選び方

構造化データは、たくさん入れればよいものではありません。ページに見えている内容に合う種類だけを入れます。サイトの種類ごとの目安は次のとおりです。

| サイト・ページ | 入れる種類 | 置く場所 |
|---|---|---|
| 会社のサイト | Organization | トップページ、または会社概要のページ |
| 店舗・事務所・教室・医院 | LocalBusiness（または、より具体的な種類） | 店舗や事務所の情報を載せたページ |
| ブログ・コラム・お知らせ | Article（BlogPosting、NewsArticle） | 記事のページ |
| 階層のあるサイト全般 | BreadcrumbList | パンくずリストを表示しているページ |
| ネットショップ | Product | 商品のページ |
| 採用ページ | JobPosting | 求人ごとのページ |

組織（Organization）には、必ず入れなければならない項目（必須のプロパティ）はありません。Googleは、名前（`name`）、URL（`url`）、ロゴ（`logo`）、SNSなどの公式アカウント（`sameAs`）、住所（`address`）、連絡先（`contactPoint`、`telephone`、`email`）などを推奨しています。ロゴの画像は112×112ピクセル以上です。すべてのページに入れる必要はなく、トップページか、会社概要のように組織を説明する1ページに置くよう勧めています。また、`OnlineStore` のように、できるだけ具体的な種類を使うことも勧めています。

ローカルビジネス（LocalBusiness）は、組織の一種です。必須のプロパティは、名前（`name`）と住所（`address`）の2つです。推奨のプロパティには、位置（`geo`）、営業時間（`openingHoursSpecification`）、電話番号（`telephone`）、URL（`url`）などがあります。飲食店なら `Restaurant` のように、業種に合う種類があればそちらを使います。

注意したいのは、評価（`aggregateRating`）やレビュー（`review`）です。Googleは、ローカルビジネスや組織のレビューを評価の星として表示する対象を、他の事業者についてのレビューを集めているサイトに限っています。自社のページに自社への評価を書いても、評価の星の表示の対象にはなりません。

記事（Article）にも、必須のプロパティはありません。推奨は、題名（`headline`）、画像（`image`）、公開日時（`datePublished`）、更新日時（`dateModified`）、著者（`author`）です。日時はISO 8601という形式で書き、タイムゾーンも入れるよう勧められています。タイムゾーンが無いと、Googlebotが使うタイムゾーンとみなされます。

パンくずリスト（BreadcrumbList）は、`itemListElement` が必須で、その中の各項目には名前（`name`）、順番（`position`）、URL（`item`）が必要です。最後の項目のURLは省略できます。項目は2つ以上必要です。Googleは、URLの構造そのものではなく、利用者がたどる典型的な道筋を示すよう勧めています。

## JSON-LDの書き方｜基本の形と例

JSON-LDは、`<script type="application/ld+json">` の中に、`@context` と `@type` から書き始めます。`@context` には語彙の場所（`https://schema.org`）、`@type` には種類の名前を書きます。以下の例の会社名やURLは、説明のための架空のものです。

会社のトップページに置く、組織の例です。

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "株式会社サンプル",
  "url": "https://www.example.com/",
  "logo": "https://www.example.com/images/logo.png",
  "telephone": "+81-3-0000-0000",
  "address": {
    "@type": "PostalAddress",
    "postalCode": "100-0000",
    "addressRegion": "東京都",
    "addressLocality": "千代田区",
    "streetAddress": "○○1-2-3",
    "addressCountry": "JP"
  },
  "sameAs": [
    "https://www.facebook.com/example"
  ]
}
</script>
```

ブログの記事に置く、記事の例です。

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "BlogPosting",
  "headline": "構造化データの入れ方",
  "image": ["https://www.example.com/images/article.webp"],
  "datePublished": "2026-12-24T10:00:00+09:00",
  "dateModified": "2026-12-24T10:00:00+09:00",
  "author": [{
    "@type": "Organization",
    "name": "株式会社サンプル 編集部",
    "url": "https://www.example.com/company"
  }]
}
</script>
```

パンくずリストの例です。トップ、ブログ、記事の順にたどるページを表しています。

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [{
    "@type": "ListItem",
    "position": 1,
    "name": "トップ",
    "item": "https://www.example.com/"
  },{
    "@type": "ListItem",
    "position": 2,
    "name": "ブログ",
    "item": "https://www.example.com/blog"
  },{
    "@type": "ListItem",
    "position": 3,
    "name": "構造化データの入れ方"
  }]
}
</script>
```

書くときに間違えやすい点は、次のとおりです。

- 引用符は半角のダブルクォーテーション（`"`）を使う。全角や、向きのある引用符（“ ”）は使えない
- 項目と項目の間にはカンマを入れ、最後の項目の後ろには入れない
- JSON-LDの中にコメントを書かない。リッチリザルトテストはコメントを無視するが、JSON-LDの決まりでは認められていないので、公開前に消すよう案内されている
- 日時はタイムゾーン付きで書く（日本時間なら `+09:00`）
- URLは `https://` から始まる完全な形で書く
- ページに書かれている内容と、構造化データの値をそろえる。営業時間や電話番号を変えたら、構造化データも直す

## 入れる場所と方法｜CMS・タグマネージャー・JavaScript

構造化データの入れ方は、サイトの作り方によって変わります。

WordPressなどのCMSを使っている場合、テーマやSEO用のプラグインが、すでに構造化データを出力していることがあります。自分で追加する前に、リッチリザルトテストにページのURLを入れ、何が検出されるかを確かめてください。同じ種類が二重に出力されていたり、内容が食い違っていたりすると、どちらが正しいのか分かりにくくなります。

Googleタグマネージャーで入れることもできます。その場合は、カスタムHTMLのタグにJSON-LDを書きます。Googleは、ページにある情報を手で書き写すのではなく、変数を使ってページから取り出すよう勧めています。書き写すと、ページを更新したときに構造化データとの食い違いが起きやすいためです。

JavaScriptで構造化データを作る方法もあります。Googleは、ページを描画した後のHTMLにある構造化データを読み取れると説明しています。ただし、商品（Product）の構造化データをJavaScriptで作ると、ショッピングのためのクロールの頻度や確実さが下がることがあると注意しています。価格や在庫が頻繁に変わる商品では、サーバー側でHTMLに含めて出すほうが安心です。

どの方法で入れた場合も、確かめるときは、コードを貼り付けるのではなく、公開したページのURLでテストしてください。実際のページで検出されるかどうかを確かめられるためです。

## ガイドライン｜やってはいけないこと

構造化データには、Googleのガイドラインがあります。守らないと、正しく書いていてもリッチリザルトの対象外になります。主な決まりは次のとおりです。

- 利用者に見えない内容をマークアップしない
- ページの内容と関係のない情報や、誤解を招く情報をマークアップしない
- 構造化データは、それが説明しているページに置く
- 構造化データを入れたページを、robots.txtやnoindexなどでGooglebotから隠さない
- 種類ごとの必須のプロパティを入れる。足りないとリッチリザルトの対象にならない

レビューについては、2026年7月にガイドラインが追加されました。実際の体験に基づかないレビューや、お金や割引、無料の商品などと引き換えに書かれたのに、そのことをはっきり示していないレビューを、ページや構造化データに含めてはいけません。

ガイドラインに反する構造化データがあると、手動による対策を受けることがあります。Googleの説明では、構造化データの手動による対策を受けると、そのページはリッチリザルトの対象から外れます。ウェブ検索での順位には影響しないとされています。手動による対策を受けているかどうかは、Search Consoleの「手動による対策」レポートで確かめられます。

## テストと公開後の確かめ方

構造化データは、入れる前と公開した後の両方で確かめます。次の順で進めてください。

1. 公開前：リッチリザルトテストで、コードかURLを入れてテストする
2. 公開直後：URL検査で、Googleがページを取得でき、構造化データを検出しているかを見る
3. 登録後：Search Consoleのリッチリザルトのレポートで、有効な項目と無効な項目を見る
4. 定期的に：手動による対策のレポートと、検索パフォーマンスを見る

リッチリザルトテストでは、公開したページのURLか、コードの貼り付けでテストできます。コードを試すときは[コード]を選んで貼り付け、[テストを実行]を押します。結果には、検出された構造化データの種類と、エラーや警告が表示されます。対応している書き方はJSON-LD、RDFa、microdataで、既定ではスマホとしてページを取得します。

リッチリザルトテストで確かめられるのは、Google検索のリッチリザルトに対応した種類だけです。schema.orgの書き方として全体が正しいかを確かめたいときは、schema.orgが提供しているSchema Markup Validator（validator.schema.org）も使えます。

公開後は、Search ConsoleのURL検査にページのURLを入れます。構造化データがあると、「拡張機能とエクスペリエンス」の欄に、検出された種類が表示されます。

Googleがサイトの中で対応する種類の有効なマークアップを見つけると、Search Consoleのナビゲーションの[拡張機能]に、種類ごとのリッチリザルトのレポートが表示されます。商品スニペットと販売者のリスティングのレポートは[ショッピング]にあります。レポートの数字はページ数ではなく項目の数で、見つかった項目のすべてではなく一部が表示されます。エラーを直したら、レポートの「修正を検証」で、修正が確かめられたかを見てください。

## FAQの構造化データとAI検索への対応

FAQのリッチリザルトが2026年5月7日で終わったことで、「FAQの構造化データは外すべきか」と迷うかもしれません。Googleは、2023年にFAQの表示を限ったときの発表で、構造化データを外してもよいが、積極的に外す必要はないと説明しています。使われていない構造化データは検索で問題を起こさず、検索結果の見た目にも影響しない、という理由です。

この説明に沿えば、すでに入っているFAQの構造化データを急いで外す必要はないと考えられます。CMSが自動で出力している場合も同じです。ただし、新しく入れても、Google検索の見た目は変わりません。構造化データの作業は、パンくずリストや組織、記事など、今も使われている種類を優先してください。ページの中のよくある質問そのものは、読む人の疑問に答える内容として、これまでどおり役に立ちます。

もう1つよく聞かれるのが、AI検索のために構造化データが要るかどうかです。Googleの生成AIの機能に向けたガイドでは、生成AIの検索に構造化データは必要なく、特別なschema.orgのマークアップを加える必要もないと説明しています。そのうえで、リッチリザルトの対象になる助けになるので、SEO全体の取り組みの一部として使い続けるのはよいことだとしています。

つまり、AI検索のために構造化データを増やすより、ページの内容そのものと、サイトの構成を整えることが先です。AI検索で引用されやすいページの作り方は「[AI検索に選ばれるホームページの仕組み](/blog/ai-search-website-structure)」で解説しています。

## 構造化データの相談

EMPLAYでは、ホームページの制作やリニューアル、公開後の更新や不具合への対応（保守）の相談を受けています。今のサイトにどんな構造化データが入っているかの確認や、サイトの作りに合った入れ方についてもご相談ください。古い書き方が残っている、プラグインとの二重の出力を整理したい、リニューアルにあわせて見直したい、といった場合も対応を検討します。

構造化データだけでなく、表示速度やサイトの構造など、サイトの内側で整える項目もあわせて見直すと、改善の順番を決めやすくなります。[無料相談のお申し込み](/contact)とあわせて、[HP制作サービス](/service/hp)の内容もご覧ください。

## よくある質問

### 構造化データを入れると、検索順位は上がりますか？

Googleの資料は、構造化データを、ページの内容を理解する手がかりと、リッチリザルトの対象になるための手段として説明しています。入れれば順位が上がるとは書いていません。順位を目的にするより、検索結果での見え方を整え、内容を正しく伝えるために入れるものと考えてください。

### リッチリザルトテストで問題が無ければ、必ず表示されますか？

いいえ。Googleは、テストで正しいと判定された構造化データでも、検索結果に表示されるとは限らないと明記しています。表示するかどうかは、検索した人や状況に合わせてGoogleが決めます。

### WordPressのプラグインが出力する構造化データだけで足りますか？

足りる場合もあります。ただし、プラグインが何を出力しているかは、サイトごとに確かめる必要があります。リッチリザルトテストにページのURLを入れ、会社の情報や住所、記事の日付などが正しく出ているか、同じ種類が二重に出ていないかを確かめてください。

### FAQの構造化データは、外したほうがよいですか？

急いで外す必要はないと考えられます。Googleは2023年の発表で、使われていない構造化データは検索で問題を起こさないと説明しています。ただし、FAQのリッチリザルトは2026年5月7日から表示されていないので、新しく入れても検索結果の見た目は変わりません。

### AI検索に引用されるには、構造化データが必要ですか？

Googleは、生成AIの検索に構造化データは必要なく、特別なマークアップも要らないと説明しています。AI検索のためには、まずページの内容とサイトの構成を整えてください。構造化データは、リッチリザルトのために使い続けるとよいものとされています。

## まとめ

構造化データは、ページの内容の意味を検索エンジンに伝える書き方です。書き方はGoogleが勧めるJSON-LDを使い、ページに見えている内容に合う種類だけを入れます。会社のサイトなら組織、店舗ならローカルビジネス、記事ならArticle、パンくずリストならBreadcrumbListから始めると進めやすくなります。

FAQのリッチリザルトは2026年5月7日に、HowToは2023年9月に表示が終わりました。種類は今後も変わるので、入れる前に検索ギャラリーで最新の状態を確かめてください。入れたらリッチリザルトテストで確かめ、公開後はURL検査とSearch Consoleのレポートで状態を見ます。

構造化データを入れても、ページがインデックスに登録されていなければ使われません。登録の確かめ方は「[Googleにインデックスされない原因と対処](/blog/google-indexing-issues-fix)」で、パンくずリストとあわせて整えたいサイト内のリンクは「[内部リンクの貼り方](/blog/internal-linking-seo-guide)」で解説しています。

## 参考にした公式の資料

- [Google 検索セントラル「構造化データ マークアップとは」](https://developers.google.com/search/docs/appearance/structured-data/intro-structured-data?hl=ja)
- [Google 検索セントラル「Google 検索上の構造化データ ガイドライン」](https://developers.google.com/search/docs/appearance/structured-data/sd-policies?hl=ja)
- [Google 検索セントラル「Google 検索がサポートする構造化データ マークアップ」](https://developers.google.com/search/docs/appearance/structured-data/search-gallery?hl=ja)
- [Google 検索セントラル「組織のスキーマ マークアップ」](https://developers.google.com/search/docs/appearance/structured-data/organization?hl=ja)
- [Google 検索セントラル「ローカル ビジネス（LocalBusiness）の構造化データ」](https://developers.google.com/search/docs/appearance/structured-data/local-business?hl=ja)
- [Google 検索セントラル「記事（Article）の構造化データ」](https://developers.google.com/search/docs/appearance/structured-data/article?hl=ja)
- [Google 検索セントラル「パンくずリスト（BreadcrumbList）のマークアップを追加する方法」](https://developers.google.com/search/docs/appearance/structured-data/breadcrumb?hl=ja)
- [Google 検索セントラル「JavaScript を使用して構造化データを生成する」](https://developers.google.com/search/docs/appearance/structured-data/generate-structured-data-with-javascript?hl=ja)
- [Google 検索セントラル「Review snippet」](https://developers.google.com/search/docs/appearance/structured-data/review-snippet)
- [Google 検索セントラル「Latest Google Search documentation updates」](https://developers.google.com/search/updates)
- [Google 検索セントラル ブログ「HowTo とよくある質問のリッチリザルトにおける変更」](https://developers.google.com/search/blog/2023/08/howto-faq-changes?hl=ja)
- [Google 検索セントラル ブログ「Google 検索結果ページを簡素化」](https://developers.google.com/search/blog/2025/06/simplifying-search-results?hl=ja)
- [Google 検索セントラル「Google 検索における生成 AI 機能に向けた最適化のための Google ガイド」](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide?hl=ja)
- [Search Console ヘルプ「リッチリザルト テスト」](https://support.google.com/webmasters/answer/7445569?hl=ja)
- [Search Console ヘルプ「リッチリザルト レポートの概要」](https://support.google.com/webmasters/answer/7552505?hl=ja)

## 関連記事

- [Googleにインデックスされない原因と対処｜Search Consoleでの確かめ方](/blog/google-indexing-issues-fix) - 構造化データを使ってもらう前提の確かめ方
- [内部リンクの貼り方｜SEOに役立つ設計とやってはいけないこと](/blog/internal-linking-seo-guide) - パンくずリストとあわせて整えるサイト内のつなぎ方
- [SEO内部対策の基本｜サイト構造・タグ設計・表示速度改善](/blog/seo-technical-optimization-guide) - サイトの内側で整える項目の全体像
- [AI検索に選ばれるホームページの仕組み｜引用されるサイトの条件と確認方法](/blog/ai-search-website-structure) - AI検索に向けたページとサイトの整え方
- [AI Overview時代のSEO対策｜AIO・LLMOの実践](/blog/aio-llmo-seo-guide) - AIの回答が出る検索での対策
$structureddatajsonldguide$,
  '/images/blog/1633356122544-f134324a6cee.webp',
  'マーケティング',
  '2026-12-24 23:39:00+09',
  '2026-12-24 23:39:00+09'
WHERE NOT EXISTS (
  SELECT 1 FROM emplay_hp.blog_posts WHERE slug = 'structured-data-json-ld-guide'
);
