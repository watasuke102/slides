#import "@watasuke102/slide:1.1.0": *
#import "@preview/cetz:0.5.1"
#show: slides.with()

/*
requirements: 以下を 30-40 分くらいで
- 「高専生活の中で、どうやって進路を考え始めたか」
- 「学外イベントに参加して何が変わったか」
- 「1年生のうちから意識しておくとよいこと」
*/

#template_title_main(
  [1年生から始める！\ 進路探索と課外活動のすすめ],
  [2026-07-13 | 宇部高専 1S リサーチワークショップ \ 筑波大学 情報メディア創成学類 4年 渡辺耀介],
)

#template_basic(
  align(horizon, grid(
    rows: 2,
    columns: 2,
    column-gutter: 1cm,
    image("img/icon512.jpg", width: 5.3cm),
    grid.cell(rowspan: 2, [
      #change_text_size(20pt)[*渡辺 耀介*] #text(fill: gray2)[WATANABE Yosuke]
      - インターネットで *わたすけ* (\@watasuke1024) として生活しています
      - 宇部高専 制御情報工学科 #change_text_size(-3pt)[(～2025.03)]\
        → 筑波大学 情報メディア創成学類 #change_text_size(-3pt)[(*3年次編入*)]
      - インタラクティブプログラミング研究室\ (*IPLAB*) WAVEチーム
      - 趣味：*ソフトウェア開発*、作曲、料理
    ]),
    align(bottom, image("img/humanForm.png", width: 5.3cm)),
  )),
)
#template_section("")
#template_section([何をしている人？])

#template_center(
  upper: [
    == 高専時代 (1)
    - 英単語テストの対策がダルかった
    - テスト対策問題を作ってクラス内に共有できるサービス「*TAGether*」を作った
      - Next.js, TypeScript, MySQL
    - けっこう多くの人に使ってもらえた
  ],
  image("img/tagether_logo.png"),
)
#template_center(
  upper: [
    == 高専時代 (2)
    - VRヘッドセットでPCのウィンドウを管理するソフトを開発
    - 2022年度の*未踏アドバンスト*という事業に採択された
    - これの派生版を作って卒業研究の単位を得た
  ],
  image("img/zwin-zen.jpg"),
)
#template_center(
  upper: [
    == 高専時代 (3)
    - 高専祭の*広報部長*になった
    - パンフレット・Webサイト・エンディング動画を制作
  ],
  image("img/kosensai.jpg"),
)
#template_basic[
  == 高専～大学
  - セキュリティや情報に関する技術を集中して学ぶ合宿\ 「*セキュリティ・キャンプ*」に参加
    - 2022：#underline[CPU自作ゼミ]
    - 2023：#underline[ネクストキャンプ]
    - 2025：#underline[チューター]（主にCコンパイラゼミ）
]

#template_basic[
  == 大学生活 (1)
  部活、サークル
  - 映画研究部
    - 名前が仰々しいが、実態は映画を観るだけ
  - 作曲サークル #change_text_size(-4pt, text(fill: gray1)[(Tsukuba DTM Lab.)])
    - ほぼ毎月、テーマを決めて曲を作り、ミニアルバムを公開
    - 2025年に7曲つくった
      - #text(fill: gray)[高専在学中の5年間では5曲しか作ってない]
]
#template_center(
  upper: [
    == 大学生活 (2)
    - *COJT* というおもしろ授業がある
    - FPGAというハードウェアをいじって映像を出力する
    - 2025年度の間ずっと取り組んでいた
  ],
  caption: [
    下の方にある装置がFPGA #change_text_size(-5pt, text(fill: gray1)[(Field Programmable Gate Array)])
  ],
  image("img/cojt_pattern.jpg"),
)

#template_section("進路はどう考えた？")
#for i in range(7) {
  template_basic[
    == なぜ編入？
    #let what_is_hci = change_text_size(
      -9pt,
      [*Human Computer Interaction* : 人間がコンピュータをどのように使うか、についての研究\ （UIデザインとか色々やる）],
    )
    #(
      (
        if (i == 6) [
          - #text(fill: green)[*高専在学中にHCIという分野を知る*]\ #what_is_hci
        ] else [
          - 高専在学中にHCIという分野を知る\ #what_is_hci
        ],
        [- HCIやりてえ～],
        [- 筑波大学にIPLABというHCIをやっている研究室がある],
        [- IPLABいきてえ～],
        [→行けました],
      )
        .slice(0, calc.min(5, i))
        .join()
    )
  ]
}
#template_basic[
  == 「HCIという分野を知る」
  - 進路というのは*早めに決めておいて損はない*だろ\ と思っていた
    - 4年生になって進学を志しても、成績が足りなくて\ 推薦をもらえない！となったら、悲しい
    - 早めに決めたら勉強を頑張れるだろう
]
#template_basic[
  == 「HCIという分野を知る」
  - 高専2年のとき*企業研究会*に参加
  - *「どの企業を見たいか」を考える過程で、\ #text(fill: green)[自分の価値観や興味を再考]できた*
  - 結果、HCIという分野を知ることが出来た
]
#for i in range(7) {
  template_basic[
    == どういうことなの
    #(
      (
        [
          + toCをやっている企業を見たいな #change_text_size(-10pt)[(企業ではなく消費者にサービスを届ける企業)]
        ],
        [+ なんで toC？toCで何をやりたい？],
        [+ *生活の身近な不便さを解決したいから*かなあ],
        [+ 不便さといえば、スマホを「取り出す」という行為って\ 面倒だよなあ],
        [
          + ウェアラブルデバイスで解決できる？
            - ずっと興味はあったので単語を知っていた
        ],
        [+ HCIとかいう分野で研究されてるらしいぞ],
      )
        .slice(0, i)
        .join()
    )
  ]
}
#template_center(
  caption: [言語化[0] #link("https://pkm.watasuke.net/notes/%E4%BA%BA%E9%96%93%E3%81%AE%E3%82%84%E3%82%8B%E3%81%93%E3%81%A8%E3%82%92%E6%B8%9B%E3%82%89%E3%81%99", change_text_size(-5pt)[(pkm.watasuke.net/notes/人間のやることを減らす)]) ],
  box(stroke: 2pt + white, inset: 2mm, image("img/pkm_reducing-human-responsibility.jpg")),
)
#template_center(
  caption: [言語化[1] #link("https://pkm.watasuke.net/notes/%E5%8F%AF%E6%90%AC%E6%80%A7%E3%81%AE%E9%AB%98%E3%81%84%E7%92%B0%E5%A2%83%E3%82%92%E4%BD%9C%E3%82%8B", change_text_size(-5pt)[(pkm.watasuke.net/notes/可搬性の高い環境を作る)]) ],
  box(stroke: 2pt + white, inset: 2mm, image("img/pkm_building-portable-environment.jpg")),
)
#template_basic[
  == 興味関心の言語化が本質なのでは？
  - はい
  - 企業研究会をきっかけとして、\ *何をしたいか・何に興味があるかを言語化した*のが効いた
]
#template_basic[
  == 進学はいいぞ
  - 人間の質が良い
    - 当然のようにプログラミングをやっている！
  - *好きな授業を取れる*
    - 時間割を自由に設定できる！
    - 筑波大学が総合大学だから、というのもある
      - いろんな学部 #change_text_size(-5pt)[(学類)] があるという意味
    - ガチの情報系からデザインの授業、専門数学/物理まで
]
#template_basic[
  == おもしろ授業
  - いろんなプログラミング言語を触ってみる
  - オリジナル*言語のコンパイラをつくる*
  - 色とは何か？を学ぶ
  - *Adobe製品*の使い方を学ぶ #change_text_size(-3pt)[(Illustrator, Photoshop, AfterEffects)]
  - デザインの基礎 #change_text_size(-5pt)[(レイアウト、タイポグラフィ、etc)] を学んで実践する
  - ライブ・コンテンツ産業の専門家による講演を聞く
  語るには余白が狭すぎる（まだいっぱいある）
]
#template_center(
  caption: [編入体験記を#link("https://watasuke.net/blog/article/what-i-did-for-univ3rd-transfer/")[ブログ]に残している],
  box(
    inset: 10pt,
    stroke: 2pt + white,
    image("img/blog.jpg"),
  ),
)

#template_section("学生向け事業のすすめ")
#template_basic[
  == 学生向け事業
  - 学生のために開催されるイベントなど
    - 以下「事業」もしくは「イベント」と呼ぶ
  - 交通費支給・参加費無料であることが多い
  - *学生の特権！！*
]
#template_basic[
  == 参加するメリット
  - 無料で参加できがち
  - たのしい
  - *手札が増える*
  - *人脈が広がる*
]
#template_basic[
  == 参加するメリット：たのしい
  - それはそう
  - 色々な人と会える
  - 色々な話を聞ける
  - *色々な刺激を受けることができる*
    - 人生のモチベに繋がる！
]
#template_basic[
  == 参加するメリット：手札が増える
  - いわゆるガクチカが驚くほど書きやすくなります
    - 適当に列挙するだけで500文字
  - 面接でも話すネタとして使える
]
#for i in range(2) {
  template_basic[
    == 参加するメリット：手札が増える
    - 動機ってそんなんでいいの??
    #if i == 1 [
      - → 個人的に、*動機はなんでもいい*と思っている
      - #text(fill: green)[*参加して、刺激を受けて、人脈を広げる*]ことが大事
      - 参加して何を得たか？というのが本質
    ]
  ]
}
#for i in range(4) {
  template_basic[
    == 参加するメリット：人脈
    #(
      (
        [*Twitterのフォロワーが増える*],
        [\ ……だから何？],
        [
          - 入ってくる*情報の量 / 種類が増える*
          - たのしい！
        ],
      )
        .slice(0, i)
        .join()
    )
  ]
}
#template_basic[
  == 参加するメリット：人脈
  - 参加した人（OB/OG）が集まっている\ *コミュニティーがある*#text(fill: gray)[（こともある）]
  - 色々な話を聞けるかも
  - イベント情報が手に入るかも
]
#for i in range(2) {
  template_basic[
    == これまでの参加/発表歴
    #set list(spacing: 0.30em)
    #set text(size: primary_font_size - 3pt)
    - 第1回 限界LT feat.Fascode
    - セキュリティ・キャンプ #text(fill: gray)[(2022, 2023, 2025)]
    - 技育展 #text(fill: gray)[2022]
    - Global Cybersecurity Camp #text(fill: gray)[2023]
    - CODE BLUE #text(fill: gray)[2024]
    - Pixiv インターン
    - Terminal Night \#1
    - Kernel/VM 探検隊
    - UNTIL. LT
    // インタラクション 2026 はTwitterではない……（研究室経由で知った）
    - 関数型まつり
    #if i == 1 [これ全部Twitterで知りました]
    // CODE BLUE はギリTwitterじゃないかもしれない（覚えてない）が、まあセキュキャンの人から聞いたのは間違いないので、人脈が広がっていいですよという話の本質を削がないだろうというところでゆるしてください
  ]
}
#template_center(
  upper: [== 参加するメリット：まとめ],
  caption: [良いフィードバックループやね],
  cetz.canvas({
    import cetz.draw: *
    set-style(
      content: (frame: "rect", stroke: 1pt + white, padding: 0.3em),
      line: (stroke: white),
      mark: (end: ">", scale: 2.1),
    )
    content((0, 0), stroke: green + 3pt, name: "0", [イベントに参加])
    content((8, 3), name: "1-0", [たのしい])
    content((8, 0), name: "1-1", [手札が増える])
    content((8, -3), name: "1-2", [人脈が広がる])
    content((17, -3), name: "2", align(center)[人から新しい\ イベントを教わる])
    line("0.east", "1-0.west")
    line("0.east", "1-1.west")
    line("0.east", "1-2.west")
    line("1-2.east", "2.west")
    line("2.south", (rel: (0, -1)), (rel: (0, -4.7), to: "0.south"), "0.south")
  }),
)
#template_center(
  upper: [== どんな事業があるの？],
  caption: [詳しくは#link("https://pkm.watasuke.net/notes/%E5%AD%A6%E7%94%9F%E5%90%91%E3%81%91%E4%BA%8B%E6%A5%AD")[こちら #change_text_size(-4pt)[(pkm.watasuke.net/notes/学生向け事業)]]],
  box(stroke: 2pt + white, image("img/project-for-student.png")),
)
#template_basic[
  == どんな事業があるの？
  #let space = 0.5em
  #set enum(spacing: space)
  #set list(spacing: space)
  #show list: set text(size: 27pt)
  #let l(t) = strong(text(fill: green, t))
  + #l[セキュリティ系]
    - セキュリティ・キャンプ
    - Global Cybersecurity Camp (GCC)
  + #l[プロジェクト支援]
    - 未踏
    - SecHack365
    - 情報科学の達人
  + #l[その他]
    - U-22プログラミングコンテスト
    - 魔法のスプレッドシート
]
#template_basic[
  == セキュリティ・キャンプ 全国大会
  - 通称#text(fill: green)[*セキュキャン*]
  - 13〜22歳の学生が対象
  - 5月に応募開始、8月中旬ごろに開催される
    - 今年はもう応募が終わっています……
  - *東京に宿泊して5泊6日の集中講義を受ける*
  - 「専門コース」と「開発コース」に分かれている
]
#template_basic[
  == 専門コース
  4つの分野から1つ選んで応募する\
  2026年は以下の通り
  #set enum(numbering: "A.")
  + *IoTセキュリティ*クラス
  + *プロダクトセキュリティ*クラス
  + *脅威解析*クラス
  + *AIセキュリティ*クラス
]
#template_basic[
  == A. IoTセキュリティクラス
  IoTデバイスにまつわる技術や脆弱性について学ぶ
  - 車載ネットワーク
  - 組み込み機器のファームウェア
  - 暗号化通信
  - HIDデバイス自作
]
#template_basic[
  == B. プロダクトセキュリティクラス
  AIを活用して製品のセキュリティを向上させる手法について学ぶ
  - セキュリティ分析LLMエージェントの実装
  - バグバウンティ
  - 脆弱性管理
]
#template_basic[
  == C. 脅威解析クラス
  サイバー攻撃について広く学ぶ
  - DLLインジェクション
  - メモリ破壊
  - レッドチーム演習
  - インシデントレスポンス
]
#template_basic[
  == D. AIセキュリティクラス
  LLMを安全に使う手法について学ぶ
  - AIエージェント
  - MCP #change_text_size(-4pt)[(Model Context Protocol)]
  - コーディングエージェント
  - Agentic AI
]
#template_basic[
  == 開発コース
  - 5日にわたって特定のテーマ1つに取り組む
  - 「ゼミ」という単位でテーマが分かれている
  - 応募時は第3希望まで選択できる
]
#template_basic[
  == 開発コース
  2026年は14個、以下はほんの一例：
  - *プロセッサ*ゼミ
  - IoT/組込み機器の*リバースエンジニアリング*ゼミ
  - *ハードウェア魔改造*ゼミ
  - *OS自作*ゼミ
  - *デバッグツール自作*ゼミ
  - 最強の*ペンテストAIエージェント開発*ゼミ
]
#template_basic[
  == どうやったら行けるの？
  *応募課題*に回答する必要がある
  #set text(size: 23pt)
  - *応募する理由を教えてください*。
    - IoTセキュリティクラス
  - *本ゼミで自作したいOSについて回答してください*
    - OS自作ゼミ
  - あなたはコンピューター自体およびコンピューターによって実現される\ 概念一般のなかで*どんな部分に強く興味をそそられますか*。
    - ハードウェア魔改造ゼミ
]
#template_center(
  caption: [2025 全国大会 Cコンパイラゼミのようす],
  [
    #set image(height: 13cm)
    #stack(
      dir: ltr,
      spacing: 0.5cm,
      image("img/seccamp25_C-compiler-seminar_tweet.jpg"),
      image("img/seccamp25_C-compiler-seminar_whiteboard.jpg"),
    )],
)

#template_basic[
  == セキュリティ・キャンプ ミニ
  - 地方で開催される
    - 山口で開催されたことないらしい泣
  - 全国大会と同じような講義が行われることもある
  - *1〜2日という短期間*で行われるが、開催回数は多い
  - *応募課題の難易度が意図的に下げられている*
]

#template_basic[
  == Global Cybersecurity Camp (GCC)
  #change_text_size(-5pt, text(fill: gray1)[- (GNU Compiler Collection ではない)])
  - 12月ごろに応募開始、2月中旬ごろに開催される
  - 一堂に会してセキュリティ関連の講義を受ける
  - 講師・受講生が*各国から参加*
  - なんと、#text(fill: green)[*無料で海外に行ける*]
    - 2026年はベトナム、2025年は台湾で開催された
]
#template_basic[
  == Global Cybersecurity Camp (GCC)
  - 講義はぜんぶ英語
  - 人々との会話も基本的に英語
    - まあどうにかなる（たぶん）
    - *コミュニケーションは#text(fill: green)[語学力より積極性！！]*#change_text_size(-10pt, text(fill: gray)[(n敗)])
]
#template_center(
  caption: [GCC 2026 Vietnam のスケジュール],
  image("img/jpn-gcc2026-timetable.png"),
)
#template_center(
  upper: [== GCC 2023 Singapore],
  caption: [マジで良かった#text(fill: gray)[（チューターとして参加）]],
  [
    #set image(height: 10.3cm)
    #stack(
      dir: ltr,
      spacing: 4mm,
      image("img/gcc23_singapore-flyer.jpg"),
      image("img/gcc23_meal.jpg"),
    )],
)

#template_basic[
  == 未踏
  - 「これを作りたい！」を支援
  - 3月あたりに公募が行われる
  - *プロジェクトの提案書*を書いて応募
]
#template_basic[
  == 未踏：メリット
  - プロジェクトマネージャ（PM）から*アドバイス等をもらえる*
    - 各プロジェクトに、IT分野の専門家がPMとして配属される
  - 支援金の給付 or 機材購入のサポート
  - 成果報告会などによって*周知の機会を得られる*
]
#template_basic[
  == 未踏
  やけに種類が多い
  #grid(
    columns: 2,
    column-gutter: 1.2em,
    row-gutter: 1.2em,
    text(fill: green, underline[*未踏ジュニア*]), [小中高生が対象],
    underline[*未踏IT*], [広い年齢層が対象],
    text(fill: red)[未踏アドバンスト], [起業を目指すプロジェクトが対象],
    text(fill: blue)[未踏ターゲット], [特定の技術を使うプロジェクトが対象],
  )
]
#template_basic[
  == 未踏ジュニア
  - *17歳以下*の小中高生&*高専生*が対象
    - 高専3年生がラストチャンス！
  - 物品購入の援助がある（*上限50万円*）
]
#template_basic[
  == 未踏IT人材発掘・育成事業
  - *25歳未満*の人が対象
  - *時給2,100円*、最大*3,024,000円*が支給される
]

#template_basic[
  == SecHack365
  - *1年を通してモノづくり*をする
    - SECURITY + _HACKATHON_ 365 DAYS という由来通り
  - 25歳以下が対象
  - 5月中旬が応募締め切り？
  - 落ちても#text(fill: green)[*フィードバックをもらえる*]
    - うれしい！！
]
#template_basic[
  == SecHack365
  - *6つのコース*からなる
    - 2025年までは5つだったが、1つ消えて2つ増えた
]
#template_basic[
  == SecHack365
  #grid(
    columns: (auto, 1fr),
    column-gutter: 1cm,
    row-gutter: 1.2em,
    [*表現駆動コース*], [3名以上のグループでハッカソン],
    [*学習駆動コース*], [付加的な学習をしながら開発を行うコース],
    [*開発駆動コース*], [開発→検証の順で改良していく？],
    [*研究駆動コース*], [セキュリティに関係した研究を行う],
    [*世界観駆動コース*],
    change_text_size(
      -1pt,
    )[好きな技術を起点として、実現したい世界の\ ためのシステムおよびサービスとして形にする],

    [*融合駆動コース*], [社会実装],
  )
]

#template_basic[
  == 情報科学の達人
  - 中2〜{高校2,*高専4*}年が対象
  - 1月下旬ごろが応募締め切り
  - *情報学分野における研究力の向上*を目指す養成プログラム
  - オンライン講習、メンターによる研究構想への助言・指導など
]
#template_center[
  #set par(leading: 0.3em)
  #grid(
    columns: (7.5cm, auto),
    column-gutter: 0.4em,
    ..(
      ("公募", "", [一般公募、高専生による応募、JOI本選進出者の推薦]),
      ("基礎コース", "約40名", [メンターとのマッチング、オンライン講習]),
      ("共同研究コース", "約30名", [メンターと共同研究]),
      ("発展研究コース", "約10名", [引き続き発展研究]),
    )
      .map(e => {
        (
          box(
            width: 100%,
            stroke: 2pt + green,
            inset: 3mm,
            strong(e.at(0))
              + if e.at(1) != "" {
                linebreak() + change_text_size(-4pt, text(fill: gray, e.at(1)))
              } else {
                []
              },
          ),
          align(left, change_text_size(-3pt, e.at(2))),
        )
      })
      .join((
        box(
          inset: (y: 0.3cm),
          rotate(180deg, scale(y: 60%, polygon.regular(
            fill: white,
            stroke: none,
          ))),
        ),
        [],
      ))
      .flatten(),
  )
]

#template_basic[
  == U-22プログラミングコンテスト
  - 22歳以下が対象
    - 学生なら28歳以下らしい！ #text(fill: gray)[(U-22とは)]
  - 作品を作って、8月末までに応募
  - ジャンル・プログラミング言語の*制限なし*
    - ゲームから便利ツールまで色々ある
]
#template_basic[
  == U-22プログラミングコンテスト
  - 開発支援ツールを利用できる
    - クラウドやプロジェクト管理サービス等
  - 賞がたくさんある
    - スポンサー企業賞という枠があるため
  - 落ちても#text(fill: green)[*フィードバックをもらえる*]
    - うれしい！！
]

#template_center(
  upper: [== 魔法のスプレッドシート],
  caption: [インターン・就活情報が集まるサイト #change_text_size(-6pt)[(事業ではない)]],
  image("img/spreadsheet.jpg"),
)

#template_center(change_text_size(12pt)[*応募しよう！！！！！！*])
#template_basic[
  == 応募しよう……？
  - 「まだ知識がないから……」
  - 「どうせ落選すると思うし……」
]
#template_basic[
  == 応募しよう！
  - 応募できる回数は意外と限られている
    - 学生限定だったり、年齢制限があったりするから
  - *応募しないと合格率は0%だが、\
    #text(fill: green)[応募したら0%を超える！！！]*
]
#template_center(
  caption: [
    #set par(spacing: 0.4em)
    毎年のように同じこと（超名言!）を言っている人がいる

    #set text(size: 14pt)
    #link("https://x.com/hikalium/status/2047331292178739577") |
    #link("https://x.com/hikalium/status/2053779736594379142")
  ],
  image("img/apply-percent.jpg"),
)
#template_center(change_text_size(17pt)[
  *落選を恐れるな！*
])
#for i in range(2) {
  template_center(
    caption: [いまから話す内容はこれがベースになっています\
      #link("https://watasuke.net/blog/article/dont-be-afraid-of-failing-when-applying/", text(
        fill: gray,
        size: 20pt,
      )[(watasuke.net/blog/article/dont-be-afraid-of-failing-when-applying)])
    ],
    [
      #box(stroke: 2pt + white, image("img/blog_application.png"))
      #if i == 1 {
        place(left + horizon, dx: 2.3cm, dy: 0.3cm, box(
          stroke: 4pt + red,
          width: 14.0cm,
          height: 1.5cm,
        ))
      }
    ],
  )
}

#for i in range(2) {
  template_basic[
    == これまでの選考通過歴
    - 2022年度 未踏アドバンスト
    - セキュリティ・キャンプ 2022 全国大会
    - 技育展 2022
    - Global Cybersecurity Camp 2023 Singapore
    - セキュリティ・ネクストキャンプ 2023
    - セキュリティ・キャンプ 2025 全国大会 チューター
    #if i == 1 [ 多い？ ]
  ]
}
#for i in range(3) {
  template_basic[
    == これまでの#text(fill: red)[落選]歴
    - U-22プロコン 2019, 2022, 2024
      - 2019, 2022は事前審査落ち、2024は1次審査落ち
    - 未踏ジュニア 2021, 2022
      - 2021は事前審査落ち、2022は2次面接落ち
    - 情報科学の達人 2024
    - SecHack365 2024, 2025
      - #change_text_size(-4pt, text(fill: gray)[フィードバック曰く「惜しかった」らしい])
    // - インターンx4 (2025)
    //   - 5社受けて1社だけ通過（終わった……）
  ]
  if i >= 1 {
    place(left + top, dx: 17.95cm, dy: 3.4em, box(width: 5.8cm, height: 1.5em, stroke: 3pt + green))
    place(left + top, dx: 15.2cm, dy: 7.27em, box(width: 5.8cm, height: 1.5em, stroke: 3pt + green))
  }
  if i >= 2 {
    place(left + top, dx: 16cm, dy: 5.6em, text(fill: green)[*成長している！*])
  }
}
#template_basic[
  == 優秀さは必須要件ではない
  - いろいろ通過していると思いきや、けっこう落選が多い
  - 百発百中レベルの人間ではないが、\ それでも通るときは通る
  - 「つよつよじゃないし……」と応募を渋るのはもったいない！
]
#template_basic[
  == 経験談：未踏ジュニア
  - 「何かに応募」という経験は\ 2019年のU-22プロコンが初
  - 「プロジェクトの提案書を書く」という経験は\ 2021年の未踏ジュニアが初
  - 勝手がわからなさすぎて書類落ち
]
#template_basic[
  == 経験談：未踏ジュニア
  - すると、以下のようなフィードバックをもらった：\
    #change_text_size(-2pt)[「実現可能かどうかを判断するのに*十分な情報が得られませんでした*」]
  - なるほどね
]
#template_basic[
  == 経験談：未踏ジュニア
  - 反省会をしよう！
  - 未踏ジュニアの公式サイトには\ *「提案書を準備しよう」というページがある*
    - メンターや修了生が書いたブログ、提案書の例がある
]
#template_center(
  caption: [たくさんある（昔はこんなになかった）],
  range(3)
    .map(i => place(
      center + horizon,
      // generate [-1, 0, 1] by adding -1
      dx: (i - 1) * 8cm,
      dy: (i - 1) * 2.5cm,
      image("img/mitoujr_app_" + str(i) + ".jpg", height: 8.3cm),
    ))
    .join(),
)
#template_basic[
  == 反省会による気付き
  提案書から*熱意が伝わってくる！*
  - 「何故このプロジェクトをやりたいのか」がはっきりわかる
  - 「それを実現できる能力がありそうだな」と思わせられる
]
#for i in range(2) {
  template_center(
    upper: [
      == 反省会の結果
      *文字数が増えた*
    ],
    grid(
      columns: (10cm, 2cm, 10cm),
      [#change_text_size(31pt)[*1,700*]字\ #text(fill: gray)[2021年の提案書]],
      if i == 1 {
        rotate(90deg, polygon.regular(fill: white, stroke: none))
      },
      if i == 1 {
        [#change_text_size(31pt, text(fill: green)[*20,000*])字\ #text(fill: gray)[2022年の提案書]]
      },
    ),
  )
}
#template_center(
  upper: [
    == 反省会の結果
    *図が増えた*（手書きの図も入れた）
  ],
  stack(
    dir: ltr,
    spacing: 5mm,
    image("img/mitoujr_proposal_fig_0.png"),
    image("img/mitoujr_proposal_fig_1.png"),
  ),
)
#template_center(
  upper: [
    == 反省会の結果
    *プロトタイプ*を作った
  ],
  caption: [動画もある（左は#link("https://youtu.be/ydeq4sO2kqU")[YouTubeにアップロードした動画]）],
  stack(
    dir: ltr,
    spacing: 5mm,
    image("img/mitoujr_proposal_proto_0.png", height: 9cm),
    image("img/mitoujr_proposal_proto_1.png", height: 9cm),
  ),
)
#for i in range(4) {
  template_basic[
    == 反省会の結果
    #(
      (
        [- 1次選考を突破できた！],
        [- →アイデアが弱くて2次面接は落ちた],
        [- しかし、面接時に色々な*アドバイス・フィードバックを頂いた*],
      )
        .slice(0, i)
        .join()
    )
  ]
}
#template_basic[
  == 落選を恐れるな！
  落ちたとしても、学べることは多い
  - フィードバック
  - 自主的な反省会
  これらによって得た知見は\ #text(fill: green)[*あらゆる課外活動の基礎*]になっている！
]
#template_basic[
  == 気付きを活かしている
  最大の知見：*熱意・経験をアピールすることの大切さ*
  - セキュキャン 2022→約 7,800 字
  - セキュキャン 2023→約 12,000 字
  - SecHack365 2024→約 14,600 字
    - #text(fill: gray)[落ちたが……]
]
#template_basic[
  == 気付きを活かしている
  - もちろん文字数が全てではない
    - 簡潔に表現するのも大事
  - ただ、熱量があるなら\ たくさん書いて*アピールしないと伝わらない！*
]

#template_center(change_text_size(7pt)[
  *応募課題を書く過程で得られるものが存在する*
])
#for i in range(3) {
  template_basic[
    == 実際の課題例
    #set par(spacing: 0.3em)
    2022年 RISC-V CPU自作ゼミの課題 #change_text_size(-6pt, text(fill: gray)[(最後の方は省略)])
    #if i >= 1 [
      #set par(leading: 0.5em, spacing: 1.1em)
      #let s = 14pt
      #set text(size: s)
      #show raw: set text(size: s)
      以下のポート定義を持つ幅8bit、深さ1024段のFIFOをSystemVerilogで記述してください。記述内容としては、付属のテストを使ってIcarus Verilogでテストをパスすることを目標とします。
      (どういう考え方をしたか評価しますので、テストをパスしない内容でもご応募いただければと思います)
      逆にテストが足りないと思ったり、付属のテストベンチが使いにくいと思ったのであれば、追加していただいても構いません。

      使用可能なSystemVerilogの言語機能はIcarus Verilogでシミュレーションが可能な範囲 (`-g2012` オプションを指定して使えるSystemVerilog 2012のサブセット) とします。また、記述したコードの動作について日本語で説明してください。

      ただし、モジュールの入出力信号のvalid/ready/dataで終わる信号については、以下の制約を満たすものとします。

      \* 全ての信号はクロック入力の立ち上がりエッジに同期しているものとする。\
      \* valid/readyともに正論理 (1'b0:デアサート、ネゲート, 1'b1: アサート) とする。\
      \* validがアサートされている場合のみ、dataの内容は有効とする。\
      \* validは一度アサートされたら、対応するreadyがアサートされるまでデアサートしてはならない。\
      \* 対応するvalid/readyの両方がアサートされているサイクルでのみデータの入出力が成立する。\
      \* validをアサートする場合は、対応するreadyに関係なくアサートしなければならない。\
      \* 例えば、readyがアサートされたらvalidをアサートするという条件にしてはならない。 (デッドロックを防ぐため)\
      \* readyは任意のタイミングでアサート・デアサートしてよい.\
    ]
    #if i >= 2 {
      place(center + horizon, block(fill: rgb("#282c34ee"), inset: 3mm, text(
        size: 80pt,
        fill: red,
      )[*?*]))
    }
  ]
}
#template_basic[
  == 謎の課題
  - SystemVerilog というものを書けば良いらしい！
  - 何それ？
]
#for i in range(2) {
  template_basic[
    == SystemVerilog
    SystemVerilog は、デジタル回路の設計および検証に使用されるハードウェア記述言語である。Verilog HDLを拡張し、回路設計と機能検証を同一言語で記述できる言語として位置づけられる。 #change_text_size(-7pt, text(fill: gray)[#link("https://ja.wikipedia.org/wiki/SystemVerilog")["SystemVerilog - Wikipedia"] より])

    #if i == 1 [
      ……つまり、*デジタル回路を作る言語*
    ]
  ]
}
#template_basic[
  == SystemVerilog
  - C言語などのプログラミング言語と*仕組みが根本から違う*
  - 当然、書き方もぜんぜん違う
  - 次のページに実際のコード例がある
    - セキュキャンの応募課題として実際に提出したもの
    - #link("https://gist.github.com/watasuke102/da25c45065a55b9a884f99ffa6c4d73c")
  #text(fill: gray3, change_text_size(
    -7pt,
  )[(コードが長すぎて、この情報を書くスペースがないため、前のページに書いている)])
]
#template_basic[
  #show raw: set text(size: 13pt)
  #show raw: set par(leading: 0.4em)
  #columns(2, ```sv
  module fifo (
    input wire clock,  // クロック入力
    input wire reset,  // 同期リセット入力

    input  wire         in_valid,   // 入力VALID
    output logic        in_ready,   // 入力READY
    input  wire [7:0]   in_data,    // 入力データ

    output logic        out_valid,  // 出力VALID
    input  wire         out_ready,  // 出力READY
    output logic [7:0]  out_data    // 出力データ
  );
    parameter LENGTH = 1024;
    parameter WIDTH  = 8;

    reg [WIDTH-1 : 0] buffer[LENGTH-1 : 0];
    int write, read;

    always @(posedge reset) begin
      out_valid <= 0;
      out_data  <= 0;
      in_ready  <= 1;
      write     <= 0;
      read      <= -1;
    end


    // FIFOに値を追加
    always @(posedge in_valid) begin
      in_ready       = 0;
      buffer[write] <= in_data;
      write         <= (write + 1) % LENGTH;
      if (read == -1) begin
        read = 0;
      end
      in_ready = 1;
    end
    // 値を出力
    always @(posedge clock) begin
      // バッファが空のとき、追加されるまでスキップ
      if (write != read && read != -1) begin
        out_data    <= buffer[read];
        // out_validがアサートされている
        // かつready済みなら次の値
        if (out_ready && out_valid) begin
          read      <= (read + 1) % LENGTH;
          out_valid <= 0;
        end else begin
          out_valid <= 1;
        end
      end
    end
  endmodule
  ```)
]
#template_center(
  caption: [なんやねんこれ],
  [
    ```sv
    always @(posedge reset) begin
      out_valid <= 0;
      out_data  <= 0;
      in_ready  <= 1;
      write     <= 0;
      read      <= -1;
    end
    ```
    #place(top, dy: 2.06cm, box(width: 14.5cm, height: 1.7em, stroke: 4pt + red))
  ],
)
#template_basic[
  == SystemVerilog
  - 書かないといけないので、書いた
  - どうやって？
    - SystemVerilogの解説記事をネットから探す
    - 図書館で本を借りる
    - GTKWaveというソフトを使って動作確認
    - *気合い*
]
#template_center(
  caption: change_text_size(
    -5pt,
  )[iPadで課題・プログラム・波形の写真を撮って、\ 寮の食堂でよるごはんを食べながらデバッグしていた],
  image("img/seccamp22-verilog.jpg"),
)
#template_center(
  upper: [
    == 結果
    - 3日くらいかけて前述のコードを書いて提出
    - 選考通過！やった～
    - ここで得た知識は*セキュキャン期間だけでなく\ 大学入学後のCOJTでも役に立つ*ことに
  ],
  stack(
    dir: ltr,
    spacing: 3mm,
    box(clip: true, inset: (left: -1cm, right: -2.5cm, top: -4.5cm), image(
      "img/cojt_pattern.jpg",
      height: 11cm,
    )),
    align(bottom + left, grid(
      columns: 2,
      column-gutter: 3mm,
      [←], [SystemVerilogで書いた回路が\ 動いているFPGA],
    )),
  ),
)
#template_basic[
  == 教訓
  - 頑張れば*知識ゼロからでもどうにかなる*ことがある
  - *取り組む過程が学びになる*
    - やるだけでも勉強になる！楽しい！
]
#template_basic[
  == そもそも過程は重要
  - セキュキャンの応募においては特に、\ 必ずしも正解である必要があるとは限らない
    - 正解のない問いが与えられることも少なくない！
  - というか、セキュキャンは「能力」よりも\ *「熱意」を重視する傾向がかなりある*
  - ex) セキュキャン 2026 専門Cトラック：\
    「正解がある設問については、"正解していること"よりも\ "正解にたどり着くまでのプロセスや熱意"を重要視しています」
]
#template_center(
  upper: [
    == 応募課題晒し
    #set list(spacing: 0.5em)
    - 応募課題を公開する文化がある
    - 検索 or #link("https://seccamp.jp")[seccamp.jp] にアクセス！
  ],
  image("img/seccamp_application-reveal.jpg"),
)
#template_basic[
  == 小まとめ
  - 落選を恐れるな！
  - 応募課題から得られるものもある！
  - 過程を大切にしよう！
  - 応募するといいことがいっぱいあるよ
]

#template_basic[
  == 応募しよう
  - とりあえず行ってみたい、経験を積みたい\
    → *セキュリティ・キャンプ* 全国大会 / ミニ
  - 何か作っている・作りたいモノのアイデアがある\
    → *U-22プロコン*、*未踏*、*SecHack365*
]
#template_center(
  caption: [#link("https://www.security-camp.or.jp/minicamp/kagoshima2026.html")[セキュキャン 2026 ミニ 鹿児島開催]の講義例],
  image("img/seccamp-mini.jpg"),
)
#template_center(caption: [おや？], box(clip: true, inset: (right: -37cm, bottom: -15.1cm), image(
  "img/seccamp-mini.jpg",
  height: 21.1cm,
)))
#template_basic[
  == 講師をやります
  - セキュリティ・キャンプ 2026 ミニ 鹿児島において\ 「*WebAssembly入門*」という講義の講師を務めます
  - Webからバイナリまで広く学べるおもしろ講義にします
  - #change_text_size(6pt)[*申込みは#text(fill: green)[8/24 (月) 16:00] まで！！*]
  #set text(fill: gray, size: 22pt)
  // - ちなみに宇部高専生を贔屓したりはしません
  //   - 選考時は所属などが隠された状態で公平に審査するため、\ そもそも不可能
  // ↑ ミニキャンプはそうではないのかも……？
]

#template_section("1年生から意識すると良いこと")
#template_basic[
  == 企業研究会に参加する
  - いろんな会社の話を聞けるので、*シンプルに面白い*
  - 進学希望でも行っておいて損はないかも？
  - 前述の通り、#text(fill: green)[*進路について考えるきっかけ*]になるかも
]
#template_basic[
  == 学生向け事業に参加する
  - #text(fill: green)[*応募までの過程で圧倒的成長！*]
  - 人脈を広げよう
  - 国の金で飛行機に乗ろう
  - 国の金で海外に行こう
]

#template_basic[
  == 授業を理解する
  - おそらく1年生の間に「*関数とグラフ*」を習う
  - 個人的に*5年間で最も重要な単元*だと思っている
  - この知識は卒業するまでずっと必要になるため
    - あまりに大事すぎて何度も出てくるので、\ 1年生の間に理解できなくても、*いつか理解すれば大丈夫*
]
#for i in range(5) {
  template_basic(
    (
      [== 便利な技術を知っておくと良いかも
        義務教育で教えるべきレベルで便利な技術3選],
      [+ Web基礎（*HTML, CSS, JS*等）],
      [+ *正規表現*],
      [+ *Markdown*],
    )
      .slice(0, i)
      .join(),
  )
}

#template_center(
  upper: [== Web基礎],
  caption: [Webサイトを改造できる],
  image("img/web-basic.jpg", width: 100%),
)
#template_basic[
  == Web基礎
  - 2割くらいは冗談
  - WebブラウザのDevToolsから*HTMLをさっくりいじれると\ 便利な場面は確実に存在する*
  - 今後も「Webサイトを見る」ことはなくならないと思う
    - LLMを遮断するサイトもある
  - Webサイトを*個人的に便利にできる能力があると良い*よね！
]

#template_basic[
  == 正規表現
  - 文字列の検索・置換が驚くほどかんたんに出来るようになる
  - コードを書く時、一定のルールに沿って\ コードを変形したくなりがち
  - レポートとかでも使える！
  - #text(fill: gray)[具体的なユースケースを示したかったが\ 時間がなくてできません]
]
#template_basic[
  == 正規表現
  - `a*` で「aを0回以上繰り返し」
  - `[abc]`で「a、b、cのどれか」
  - `(abc|axy)` で「abcもしくはaxy」
  - `x*(y|z)` は `y`, `xy`, `xxxxz`等にマッチする
    - xが0個以上連続して、最後はyもしくはzである文字列
]

#template_center(
  upper: [== Markdown],
  caption: [こういうの],
  [
    #show raw: set text(size: 23pt)
    ```md
    # title
    **hello!**

    This is horizontal line

    ---

    ## list
    - list 1
    - list 2
    ```
  ],
)
#template_basic[
  == Markdown
  - 以前は「便利だが言うほど重要ではない」技術だった
  - しかし、*時は大LLM時代*
  - プロンプトをMarkdownで書くと良いとされている
]
#template_basic[
  == Markdown
  - `#` から始まる行は*見出し*
    - `#`が多いほど重要度が小さくなる
  - `**` で囲むと*太字*
  - `---` で*区切り線*
  - `- ` から始まる行が連続すると*箇条書き*
]

#template_basic[
  == まとめ
  - 自分の*興味関心を言語化すると、進路を決めやすい*かも
    - 企業研究会への参加がトリガーになるかも？
  - *学生向け事業に応募しよう*
    - 落選を恐れないで！過程も大事だし学びがある！
  - セキュリティ・キャンプ ミニをよろしくおねがいします
  - 質問があったら *Twitter (\@watasuke1024)* か\ Instagram (\@watasuke102) とかで聞いてください
  #place(bottom + right, dy: -0.3cm, image("img/icon512.jpg", height: 4cm))
]
