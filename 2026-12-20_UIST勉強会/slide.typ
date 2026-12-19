#import "@watasuke102/slide:1.3.0": *
#import "@watasuke102/image-clip:1.0.0": *
#import "@preview/cetz:0.5.2"
#show: slides.with()
#show super: e => {
  h(0.75mm)
  text(0.90em, e)
}

#show link: it => {
  show underline: it => it.body
  it
}
#template_bio_with_humanform[
  #text(1.6em)[*渡辺 耀介*]#h(6mm)#text(gray2)[WATANABE Yosuke]
  - 筑波大学 *IPLAB* / 情報メディア創成学類 B4
  - 研究のモチベ：「可搬性の高い環境」を作ること
    - #text(0.90em)[xRデバイスを使って*どこでも快適に作業したい*！]\ #v(-3mm) // ← ??
  - #text(0.92em)[これ↑のためのシステム *#text(1.356em, green)[yabe]をOSSとして公開中*]
    - #text(0.827em)[xRデバイス上で2D/3Dアプリを実行してxR空間へ配置]
    - #underline(link("https://yabe-org.github.io"))
  - #text(1.021em)[趣味：ソフトウェア開発、作曲、料理]
  #place(right + bottom, dy: 10mm, stack(
    spacing: 10mm,
    move(dy: -30.6mm, cetz.canvas(length: 7cm, {
      import cetz.draw: *
      set-style(mark: (end: ">", scale: 2, fill: white))
      line((0, 0), (0.40, 0), stroke: white + 4pt)
    })),
    image(
      "img/yabe-org.github.io.svg",
      width: 40mm,
    ),
  ))
]

#let main(
  paper_name,
  doi,
  authors,
  orgs,
  content,
  lower: [],
) = template_basic[
  #set text(size: 20pt)

  #show heading: set block(below: 0.17em) // between title and authors
  #set par(leading: 0.29em)
  #heading(link("https://doi.org/" + doi, text(25pt, weight: "extrabold", paper_name)))

  #set par(
    leading: 0.45em, // between authors and orgs
    spacing: 0.75em, // between orgs and body
  )
  #text(fill: gray2, size: 0.8em, [#authors \ #text(size: 0.75em, orgs)])

  #set text(primary_font_size)
  #content

  #align(center + bottom, lower)
]

#let greenbox(body) = box(
  width: 100%,
  inset: (bottom: 5mm, rest: 4mm),
  radius: 2pt,
  fill: green,
  text(black, weight: "bold", body),
)
#let image_with_cap(contents) = [
  #set text(0.75em)
  #stack(dir: ttb, spacing: 2mm, contents.at(0), align(center, contents.at(1)))
]
#let step_img(contents) = align(bottom + center, stack(
  spacing: 1.5mm,
  ..contents
    .map(image_with_cap)
    .intersperse(
      align(horizon, move(dy: -4.5mm, scale(x: 60%, rotate(90deg, polygon.regular(
        fill: gray1,
        size: 6mm,
      ))))),
    ),
))

//

#(
  (
    [
      // *文脈に応じて機能を提示するシステム*#text(0.8em)[の]\ #text(green)[*#text(1.3em)[評価フレームワーク]を提案*]
      #text(0.97em)[状況に応じて必要な機能を提示する*文脈適応型xRはプロトタイプを\ ユーザ実験1回のみで評価*]→#text(blue)[*手法同士の体系的な比較が不可能*]
      #greenbox[文脈適応型xRシステムを体系的に評価するフレームワーク\ *ContextXR*を提案]
      #set image(height: 43mm)
      #step_img((
        (
          image(image_clip(path("img/contextxr_fig1.jpg"), (
            top: 31,
            bottom: 262,
            left: 33,
            right: 1046,
          ))),
          par[*文脈*を抽出],
        ),
        (
          image(image_clip(path("img/contextxr_fig1.jpg"), (
            top: 348,
            bottom: 22,
            left: 30,
            right: 1097,
          ))),
          par[*Functional Facet*を参照],
        ),
        (
          image(image_clip(path("img/contextxr_fig1.jpg"), (
            top: 192,
            bottom: 169,
            left: 1012,
            right: 14,
          ))),
          par[データセットに基づき*機能を提案*],
        ),
      ))
    ],
    [
      #stack(
        spacing: 7mm,
        image_with_cap((
          image(image_clip(path("img/contextxr_fig2.jpg"), (left: 190)), height: 103mm),
          [Functional Facetのグラフ],
        )),
        [
          #set enum(spacing: 0.75em)
          #set image(width: 153mm)
          #stack(
            dir: ttb,
            spacing: 1fr,
            text(22pt)[
              == 貢献
              + 意図を単位とした機能のグループ\ *"Functional Facet" を定義*
              + MineXR#text(0.8em)[ \[Cho et al.\@CHI '24\] ]を再注釈した\ データセット*MineXR++ を作成*
            ],
            align(right, image_with_cap((
              image(
                image_clip(path("img/contextxr_fig1.jpg"), (
                  top: 342,
                  bottom: 20,
                  left: 434,
                  right: 430,
                )),
              ),
              [MineXR++],
            ))),
          )
        ],
      )
    ],
  ).map(e => main(
    [A Benchmarking Framework for Context-aware XR Interfaces],
    "10.1145/3830398.3830675",
    [Hyunsung Cho#super[(1)], Sarah Yewon Yun#super[(1)], Nancy Ruonan Sun#super[(1)], Ben Lafreniere#super[(2)], Mark Parent#super[(2)], Kashyap Todi#super[(2)], Tanya R. Jonker#super[(2)], Hrvoje Benko#super[(2)], Tongshuang Wu#super[(1)], David Lindlbauer#super[(1)]],
    [(1) Carnegie Mellon University, (2) Reality Labs Research, Meta],
    e,
  ))
).join()

//

#(
  (
    [
      #set par(spacing: 0.55em)
      #text(
        0.80em,
      )[xRシステムにおける既存のインタラクションは*手に大きく依存*]
      #v(-1mm)
      #stack(
        [→],
        text(blue)[*両手が塞がった状態では使用できない*],
      )
      #greenbox[手が塞がっている状態でも*#text(1.25em)[腕の動き等を用いて操作]する\ "opportunistic body input"* を提案]

      #set image(width: 77mm)
      #step_img((
        (
          image(image_clip(path("img/dobi_fig1.jpg"), (
            top: 240,
            bottom: 102,
            left: 35,
            right: 930,
          ))),
          par[注視+運動で*トリガ*],
        ),
        (
          image(image_clip(path("img/dobi_fig1.jpg"), (
            top: 60,
            bottom: 290,
            left: 490,
            right: 490,
          ))),
          par[動作による*制御*],
        ),
        (
          image(image_clip(path("img/dobi_fig1.jpg"), (
            top: 250,
            bottom: 90,
            left: 925,
            right: 30,
          ))),
          par[静止して*終了*],
        ),
      ))
    ],
    grid(
      columns: (66mm, 1fr),
      gutter: 5mm,
      [
        #set image(width: 100%)
        #image(image_clip(path("img/dobi_fig2.jpg"), (top: 0, bottom: 210, left: 237, right: 8)))
        #align(bottom, image("img/dobi_fig9.jpg"))
        // image(image_clip(path("img/dobi_fig2.jpg"), (
        //   top: 20,
        //   bottom: 360,
        //   left: 245,
        //   right: 10,
        // ))),
        // image(image_clip(path("img/dobi_fig2.jpg"), (
        //   top: 164,
        //   bottom: 217,
        //   left: 245,
        //   right: 10,
        // ))),
      ],
      [
        #set enum(spacing: 0.7em)
        #set text(20pt)
        == 貢献
        + #text(0.88em)[Elicitation Study#text(0.80em)[により]]*利用シーン6個&入力手法11個を特定*
          - 料理・掃除・修理・手洗い・歩行・着座
        + *DOBI*#text(0.8em, gray)[ (Dynamic Opportunistic Body Input) ]として手法を実装
          - トリガおよび関節の*検出精度は90%以上*
        + 1次元Fitts' lawタスク#text(0.90em)[を用いたユーザ実験により]DOBIを検証
          - TP = *2.62* [bit/s], ER = *5.0%*, SUS = *84.2*
        #v(-2mm)
        == 今後の課題
        #v(4mm)
        1次元的ではない制御への応用、外部デバイス依存からの脱却
      ],
    ),
  )
    .map(e => main(
      text(
        0.88em,
      )[DOBI: Dynamic Opportunistic Body Input via Spare Joint Recruitment for Hands-Free XR],
      "10.1145/3830398.3830670",
      [Rachel Kim#super[(1)], Xun Qian#super[(2)], Sang Ho Yoon#super[(1)]],
      [(1) KAIST, (2) Google],
      e,
    ))
    .join()
)
