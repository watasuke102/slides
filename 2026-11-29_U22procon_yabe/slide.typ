#import "@watasuke102/slide:1.2.0": *
#import "@watasuke102/image-clip:1.0.0": *
#show: slides
#import "@preview/cetz:0.5.2"
#set underline(stroke: 3pt, offset: 0.19em)

#let title = page(
  header: none,
  grid(
    rows: (1fr, auto, 1fr),
    [],
    [
      #align(horizon, grid(
        columns: (1fr, auto),
        column-gutter: 5mm,
        {
          // place(top + left, dx: -3mm, dy: -16.4mm, box(fill: green, height: 20mm, width: 285mm))
          // place(top + left, dx: -3mm, dy: 102.0mm, box(fill: green, height: 20mm, width: 285mm))
          show heading: set text(size: 40.7pt, weight: "regular")
          set par(leading: 0pt, spacing: 0pt)
          move(dy: -4.9mm, heading(level: 1)[
            #text(1.95em, weight: "black", green)[yabe]#text(1.20em, weight: "bold")[:] #text(
              1.27em,
            )[An]\
            #v(12mm)
            #text(1.40em)[Integrated ]\
            #v(8mm)
            #text(1.80em, green, weight: "semibold")[xR] #text(1.21em)[Working]\
            #v(8mm)
            #text(1.18em)[Environment]\
          ])
        },
        grid.cell(rowspan: 2, image(
          image_clip(
            path("img/thumbnail.jpg"),
            0, /*(left: 470, right: 130, top: 120, bottom: 190)*/
          ),
          width: (297.0mm - main_margin.x * 2) * ((1 + calc.sqrt(5)) / 2 - 1),
        )),
      ))
    ],
    [
      #align(horizon + center, text(18pt)[
        #text(gray)[2026-11-29 | U-22プロコン #text(0.90em)[最終審査会]]
        #text(1.2em)[*わたすけ*]#text(0.910em)[ (26U220367)]
      ])
    ],
  ),
)
#title

#template_center(text(3em)[*みなさん*])
#template_center(
  stack(
    image("img/deskpc.png"),
    text(1.2em)[*パソコン*、好きですか？],
  ),
)
#template_center(
  grid(
    rows: (1fr, auto),
    row-gutter: 3mm,
    image("img/myenv.jpg"),
    [自宅の環境（モニタ*3枚* !）],
  ),
)
#for i in range(2) {
  template_center(
    stack(
      image("img/notepc.png"),
      text(1.2em)[*ノートパソコン*、好きですか？],
    ),
  )
  if i == 1 {
    place(center + horizon, cetz.canvas(length: 7cm, {
      import cetz.draw: *
      set-style(line: (stroke: rgb("#e31") + 30pt))
      line((-1, -1), (1, 1))
      line((-1, 1), (1, -1))
    }))
  }
}
#for i in range(2) {
  template_center[
    #set image(height: 82mm)
    #let c(img, cap) = {
      set text(1.4em)
      box(stroke: 2pt + white, inset: (x: 5mm, y: 10mm), img)
      move(dy: -8mm, place(bottom + center, box(fill: gray4, inset: 3mm, cap)))
    }
    #stack(dir: ltr, c(image("img/myenv.jpg"), [自宅]), text(3em)[→], c(
      image("img/notepc.png"),
      [外出先],
    ))
    #if i >= 1 {
      place(center + horizon, box(
        inset: (bottom: 20pt, rest: 18pt),
        fill: red,
        align(
          center,
          par(leading: 2.5em, text(
            size: 2.48em,
            fill: black,
          )[*モニタの枚数が少ない* !\ *作業状況の連続性*がない！]),
        ),
      ))
    }
  ]
}
#template_center(
  upper: [== 「作業状況の連続性」とは？],
  caption: [ウィンドウもエディタも開き直し！\ あのファイル、デスクトップPCにしか入ってないかも……],
  stack(dir: ltr, spacing: 1mm, image(width: 130mm, "img/myenv.jpg"), text(1.5em)[→], image(
    width: 130mm,
    "img/narrow.jpg",
  )),
)
// #template_basic[
//   == 人生目標：#text(1.3em, green, link("https://pkm.watasuke.net/notes/%E5%8F%AF%E6%90%AC%E6%80%A7%E3%81%AE%E9%AB%98%E3%81%84%E7%92%B0%E5%A2%83%E3%82%92%E4%BD%9C%E3%82%8B")[可搬性の高い環境]) が欲しい！
//   - *いつでも*
//   - *どこでも*
//   - *全く同じ* // (開かれているウィンドウ等の状態が)
//   作業環境にアクセスしたい！
// ]

#template_center(text(2em)[*ところで*])
#template_center(
  stack(
    spacing: 5mm,
    image(height: 130mm, "img/vrhmd.png"),
    text(1.2em)[*VR*、好きですか？],
  ),
)
#template_center[
  #align(center, stack(
    spacing: 12mm,
    dir: ltr,
    ..(
      ("VR", "仮想現実", "Virtual Reality"),
      ("AR", "拡張現実", "Augmented Reality"),
      (
        "MR",
        "複合現実",
        "Mixed Reality",
      ),
    ).map(e => align(center, box(stroke: 2pt + white, inset: 4mm, radius: 3pt, stack(
      spacing: 4mm,
      text(2.4em, green, weight: "extrabold", e.at(0)),
      text(1.10em, e.at(1)),
      text(0.75em, gray, e.at(2)),
    )))),
    [...],
  ))
  #par(text(1.5em)[↓])
  まとめて#text(1.5em)[*xR*]と呼びます
]
#template_basic[
  == xRの台頭
  VRヘッドセット・ARグラス等のHMD #text(0.7em, gray)[(ヘッドマウントディスプレイ)] が\
  #text(green, 1.36em)[*無限にデカい仮想空間を作ってくれる*]
  #stack(dir: ltr, spacing: 2mm, [→], [
    xR空間にウィンドウを置けば\ *物理モニタがなくてもOK*\ #text(0.85em, gray)[(= 可搬性の高い環境)]

    #text(green, 1.17em)[*全てのPC作業を\ HMDだけで行いたい！*]
  ])
  #place(right + bottom, image(height: 95mm, image_clip(path("img/zwin-on-quest.jpg"), (
    top: 330,
    bottom: 80,
  ))))
]
#template_center(
  upper: [== 既存のxR作業環境],
  caption: [ネットワーク経由で*PCのウィンドウをストリーミング配信*],
  [
    #set image(height: 77mm)
    #stack(
      dir: ltr,
      spacing: 8mm,
      ..(
        (image("img/immersed.jpg"), [Immersed]),
        (image("img/zwin-on-quest.jpg"), [zwin-project]),
        (image("img/window-space.jpg"), [WindowSpace]),
      ).map(e => stack(
        spacing: 3mm,
        e.at(0),
        align(center, text(1.2em, weight: "extrabold", e.at(1))),
      )),
    )
  ],
)
#for i in range(4) {
  template_basic[
    #let then(body) = block(above: 0.7em, stack(dir: ltr, spacing: 4mm, [→], body))
    #show strong: set text(1.20em)
    #set text(0.9em)
    #set list(spacing: 1.4em)
    == 既存のxR作業環境
    #(
      (
        [- #text(green)[*xR空間にウィンドウを自由に配置*]できる],
        [
          - ストリーミング元となる#text(red)[*パソコンが必要*]\
            // #text(0.8em)[しかも ]*同一ネットワークへの接続が必要*#text(0.9em)[である場合が多い]
            #then[*HMD*#text(0.75em)[ (と周辺機器) ]*だけ* 持ち運んで\ #text(green)[*どこでも同じ環境で作業を再開*]したい]
        ],
        [
          - ネットワークによっては#text(red)[*解像度が低い＆遅延がある*]\
            #then[ストリーミングをやめて、#text(green)[*HMD内でアプリを動かしたい*]]
        ],
        [
          - #text(red)[*複数の3Dアプリを同時に起動できない*]\
            #then[2D & 3Dアプリを#text(green)[*同時に複数起動して協調動作*]させたい]
        ],
      )
        .slice(0, i + 1)
        .join()
    )
  ]
}
#template_center(text(2em)[*全部を備えたアプリはない*]) // なおVision Pro……？（アプリではないので）
#template_center(text(2em)[*なので、作りました*])

#title
#template_center(
  caption: text(
    0.7em,
    gray3,
  )[フォールバック用スライドをスキップするには#ref(<end-of-demo>, form: "page", supplement: none)ページまでジャンプ],
  text(5em, green)[*demo*],
)
#template_basic[== レイの操作]
#template_basic[== 設定の編集]
#template_center(
  caption: [C++で定義された設定ファイルのスキーマ],
  [
    #show raw: set text(0.76em)
    ```cpp
    constexpr auto kConfigTable = schema::table(
    schema::field<"input">(schema::table(
      schema::field<"pointer">(schema::table(
        schema::field<"movement_multiplier", double>(
           "This value will be multiplied to the amount of pointer movement",
           1.0
        ),
        schema::field<"scroll_multiplier", double>(
           "This value will be multiplied to the amount of pointer scroll",
           1.0
        )
      )), // pointer
    ...
    ```
    // ))) コードの一部を抜粋しているので、このコメントがないとVimの % （対応しているカッコに移動）がバグる
  ],
)
#for i in range(2) {
  template_center(
    caption: [Luaから呼べる関数の定義],
    [
      #show raw: set text(0.81em)
      ```cpp
      engine->create_field("add_workspace_index",
      schema::FunctionEntry<int(int)>::create({
              .description =
                  "Add to the current workspace index (can be negative)",
              .parameter_names = {"delta"},
          },
          [this](int delta) {
            this->dispatchers_.emplace_back([delta]() {
              server::get().workspace.add_scene_index(delta);
            });
            return Dispatchers::get_next_dispatcher_id();
          }));
      ```
      #if i >= 1 {
        place(top + left, dx: 83mm, dy: 14mm, box(stroke: 5pt + red, width: 43mm, height: 12mm))
        place(top + left, dx: 132mm, dy: 14mm, box(fill: red, inset: 2mm, text(black)[
          ←intを引数とする関数
        ]))
        place(top + left, dx: 147mm, dy: 45mm, box(fill: white, inset: 2mm, text(black, 0.85em)[
          ←LSPから見える引数名
        ]))
        place(top + left, dx: 87mm, dy: 65mm, box(fill: red, inset: 2mm, text(black)[
          ←Luaから渡された引数がここに来る
        ]))
      }
    ],
  )
}
#template_center(
  caption: [コンポジタ実装側：設定値の呼び出し],
  [
    ```cpp
    void ServerPointer::handle_pointer_move_relative(
      float dx, float dy) {
      const auto multiplier = static_cast<float>(
        yabe::core::server::get()
          .setting
          .config
          .get<"input", "pointer", "movement_multiplier">()
        );
    }
    ```
  ],
)
#template_center(
  caption: [ユーザー側：設定項目の補完&ドキュメント表示],
  box(stroke: 2pt + white, image("img/config_lsp.jpg", width: 100%)),
)
#template_center(
  caption: text(0.97em)[ユーザー側：不正な型に対する警告、for文によるキーバインド定義],
  box(stroke: 2pt + white, image("img/config_err-and-scripting.jpg")),
)
#template_basic[== ウィンドウのグルーピング]
#template_basic[== 3Dアプリへのペースト]
#template_basic[== Blenderプレビュー]

#template_center(text(3em)[*デモ終了* <end-of-demo>])
#template_center(
  caption: [
    #set text(0.9em)
    #let hu(e) = underline(stroke: 4pt + green, offset: 0.23em, e)
    #let vu(e) = underline(stroke: (thickness: 3pt, paint: blue, dash: "dashed"), offset: 0.23em, e)
    マウスの#hu[水平]・#vu[垂直]方向の入力が、\ *レイ#text(0.8em, gray1)[ (光線) ]を半径とする球*の#hu[方位角]・#vu[仰角]成分に加算される
  ],
  image("img/yabe_raycursor.svg"),
)
#template_center(
  caption: [
    #set text(0.9em)
    #set par(leading: 0.5em, spacing: 0.9em)
    #let hu(e) = underline(stroke: 4pt + green, offset: 0.23em, e)
    #let vu(e) = underline(stroke: (thickness: 3pt, paint: blue, dash: "dashed"), offset: 0.23em, e)
    ウィンドウ座標も同様に#hu[方位角]・#vu[仰角]成分で表される

    #text(green)[*奥行き成分を固定して自由度を削減*]、2次元的な入力しかできない\ マウスでもウィンドウを3次元的に移動可
  ],
  image("img/yabe_window.svg"),
)
#template_basic[
  == なぜ球体？
  ユーザは#text(green)[*自身を中心とする球を形成*]するように\ ウィンドウを配置する傾向にある
  #set text(0.66em)
  #set underline(stroke: 1pt)
  - Kobayashi et al. #link("https://dl.acm.org/doi/10.1145/3485279.3485294")[Translating The Benefits Of Wide-band Display Environments Into An XR Space] (SUI '21)
  - Liu et al. #link("https://dl.acm.org/doi/10.1145/3567729")[Effects of Display Layout on Spatial Memory for Immersive Environments] (PACMHCI Vol. 6, No. ISS, '22)
  - Büschel et al. #link("https://dl.acm.org/doi/10.1145/3772318.3791416")[Spatial Context Switches During Knowledge Tasks in Extended Reality] (CHI '26)
]

#let all_components = template_basic[
  #set par(leading: 0.35em)
  #show heading: set block(above: 0.94em, below: 0.3em)
  #show stack: set block(below: 0.5cm)
  #let part(name, desc, lang) = block(below: 0.5cm, box(
    inset: (x: 0.25cm, top: 0.3cm, bottom: 0.3cm),
    stroke: 2pt + green,
    grid(
      columns: 2,
      rows: 2,
      row-gutter: 0.5em,
      column-gutter: 0.8em,
      strong(text(size: 1.3em, name)),
      align(right, move(dy: 0.8mm, box(
        inset: (bottom: 3mm, rest: 2mm),
        fill: white,
        radius: 2pt,
        text(black, 0.65em, weight: "bold", lang),
      ))),
      grid.cell(colspan: 2, text(size: 0.75em, fill: gray1, desc)),
    ),
  ))

  == コアライブラリ
  #stack(
    dir: ltr,
    spacing: 1cm,
    part[compositor][静的ライブラリとして提供される\ Waylandコンポジタ][C++],
    part[Andlify][ptrace() により疑似chrootを実現する\ Android用ライブラリ][Kotlin & C++],
  )
  == クライアント
  #stack(
    dir: ltr,
    spacing: 1cm,
    part[xreal][UnityおよびXREAL SDKを用いて\ 作成されたクライアント][Kotlin & Unity (C\#) & C++],
    part[xreal-client][Andlifyを用いて\ Waylandクライアントの起動を行うアプリ][Kotlin & C++],
  )
  #part[openxr][XREAL AURAおよびMeta Quest 2等、\ OpenXRをサポートするデバイス用クライアント][C++]
]
#all_components

#let component = (stroke: 3pt + white, a) => {
  box(stroke: stroke, inset: (bottom: 5mm, rest: 3mm), align(center, a))
}
#for i in range(2) {
  template_basic[
    == 対応デバイス
    - XREAL Beam Pro + (XREAL Air, XREAL 1S, ...)
    - Meta Quest 2 & 3
    - HTC VIVE Focus Vision
    - XREAL AURA
    #underline[OpenXRに対応した#text(if i >= 1 { green } else { white })[*Androidベース*] のHMD]\ #text(0.85em)[および]#underline[Beam Pro + XREALグラス]で利用可能
    #if i >= 1 {
      place(left, dx: 23mm, dy: -10mm, box(stroke: 6pt + green, width: 44mm, height: 15mm))
      place(left, dx: 27mm, dy: 8mm, text(green)[↑*AndroidベースのOS*を搭載])
    }
  ]
}
#for i in range(3) {
  template_basic(
    (
      [
        == Android
        AndroidはLinuxをベースとしたOSであるため\
        *Linux用バイナリが動く*
      ],

      [……と思いきや、細かい差異によってうまく動かないがち\ 都度#text(red)[*パッチを当てたり再ビルドしたりするのは大変*]],

      [→ 相違点を吸収する変換レイヤーがあればOK],
    )
      .slice(0, i + 1)
      .join(parbreak()),
  )
}

#template_basic[
  == Andlify
  #set enum(spacing: 0.8em)
  + tarball形式のLinux環境を展開
  + ptrace() を用いて*プロセスを生成&監視*
  + システムコールを横取り、必要に応じて*書き換え*
  #v(-5mm)
  #cetz.canvas({
    import cetz.draw: *
    set-style(stroke: 2pt + white)
    let distance = 8
    content(name: "c", (-7.8, 0), component(text(0.85em)[クライアント]))
    content(name: "a", (0, 0), component([Andlify]))
    content(name: "l", (12.7, 0), component([#text(0.85em)[Android]#text(
        0.69em,
      )[ (のLinuxカーネル)]]))

    line("c.south", (rel: (0, -6.5)))
    line("a.south", (rel: (0, -6.5)))
    line("l.south", (rel: (0, -6.5)))

    set-style(mark: (end: ">", scale: 1.5))
    line(name: "a2c", "a.west", "c.east")
    content((rel: "a2c", to: (0, 0.75)), text(0.9em)[exec])

    line(name: "1", (rel: "c.south", to: (0, -1.5)), (rel: (7.8, 0)))
    content((rel: "1", to: (0, 0.7)), text(0.75em)[① open: /etc/passwd], name: "1desc")
    content((rel: "1desc.east", to: (0.83, -0.3)), anchor: "west", text(0.80em)[② 所有権チェック])
    line(name: "2", (rel: "a.south", to: (0, -3.4)), (rel: (12.7, 0)))
    content((rel: "2", to: (0, 0.7)), text(0.72em)[③ open: #strong[\$filesDir/rootfs/]etc/passwd])
    line(name: "3", (rel: "l.south", to: (0, -5.7)), (rel: (-20.5, 0)))
    content((rel: "3", to: (2.12, 0.7)), text(
      0.75em,
    )[④ ファイルディスクリプタ])
  })
]

#[
  #all_components
  #place(top + left, dx: -5mm, dy: 67mm, box(
    stroke: red + 9pt,
    width: 278mm,
    height: 44mm,
  ))
  #place(bottom + left, dx: 49mm, dy: -9mm, box(
    fill: red,
    inset: 5mm,
    text(1.5em, black)[*なぜXREAL用に2つ ?*],
  ))
]
#for i in range(2) {
  template_basic[
    == 制約
    - #underline[対象API 29]以上のアプリは自身のデータ領域にある\ バイナリに対して*`exec()`系syscallを実行できない*
      // https://github.com/termux/termux-app/issues/1072
      - #text(0.87em)[展開したLinux環境内の]#text(fill: red)[*Waylandクライアントを実行できない！*]
    - XREAL SDKは*#underline[対象API 31]以上が必須*
    - XREALグラス用アプリの開発に*XREAL SDKは必須*
    #if i >= 1 {
      stack(
        dir: ltr,
        spacing: 0.2em,
      )[→][#text(0.9em)[API 28以下の]*Waylandクライアントを実行するアプリ*#text(size: 0.8em)[と]\ #text(0.9em)[API 31の]*XREAL SDKを用いてレンダリングするアプリ*#text(size: 0.8em)[とに]分離]
    }
  ]
}
// 図のときに口頭で説明する
// #template_basic[
//   == 解決策
//   + クライアントアプリ側で、\ *Waylandソケットを模倣するUNIXソケット*を作成
//   + Waylandクライアントがそこに connect() してきたら、\ *fdをBinder経由でコンポジタアプリに送信*
//   // Androidだと sendmsg() によるfd送受信はうまくいかなかった
//   + コンポジタは wl_client_create() を使って\ クライアントをfdから登録
// ]

#template_center[
  #set text(size: .9em)
  #set par(leading: 0.2em)
  #v(-12mm)
  #cetz.canvas({
    import cetz.draw: *
    set-style(stroke: white + 2pt, mark: (end: ">", scale: 2))

    let distance = 7.8
    // Left (yabe-xreal)
    content((-distance, -0.3), name: "heading_l", move(dy: -3mm)[
      #strong(text(0.85em, green)[yabe-xreal])
      #text(fill: gray, size: 0.8em)[(API 31)]
    ])
    content(
      name: "unity",
      (rel: (0, 1.0)),
      anchor: "south",
      component(stack(
        dir: ltr,
        spacing: 0.2cm,
        move(dy: 0.09em, image("img/unity.svg", height: 0.9em)),
        [Unity#text(size: 0.7em, baseline: -0.15em)[ \+ ]XREAL SDK\ #text(size: .6em)[responsible for rendering & input]],
      )),
    )
    content(
      name: "service_l",
      (rel: "unity.east", to: (-0.8, 3.7)),
      anchor: "east",
      component(stack(dir: ltr, spacing: 0.15em, image(
        "img/android.svg",
        height: 1.1em,
      ))[*Service*]),
    )
    content(
      name: "compositor",
      (rel: "unity", to: (0, 7.1)),
      anchor: "south",
      component(stack(
        dir: ltr,
        spacing: 0.3em,
        image(
          "img/wayland.png",
          height: 1.9em,
        ),
        align(horizon)[*Compositor*\ #text(size: .65em)[static library written in C++]],
      )),
    )
    rect-around(
      "unity",
      "service_l",
      "compositor",
      padding: (x: 0.4, bottom: 0.2, top: 0.4),
      stroke: 2pt + green,
    )

    // right (yabe-xreal-client)
    let distance_in_right = 3.9
    content((+distance, 0), name: "heading_r", [
      #strong(text(
        0.85em,
        fill: green,
      )[yabe-xreal-client])
      #text(fill: gray, size: 0.8em)[(API 28)]
    ])
    content(
      name: "storage",
      (rel: "heading_r", to: (0, 0.6)),
      anchor: "south",
      box(
        stroke: (paint: white, thickness: 2pt, dash: "densely-dashed"),
        inset: (x: 0.3cm, top: 28mm, bottom: 0.3cm),
        align(
          center,
          text(
            size: 0.85em,
          )[storage:#text(size: 0.7em)[/data/user/0/org.yabe.xreal_client/files/rootfs]],
        ),
      ),
    )
    // right
    content(
      name: "rootfs",
      (rel: "storage.south", to: (4.0, 1.2)),
      anchor: "south",
      component[/usr, /etc, ...],
    )
    content(
      name: "andlify",
      (rel: "rootfs", to: (0, 3.6)),
      anchor: "south",
      component(stroke: green + 3pt)[*Andlify*],
    )
    content(name: "clients", (rel: (0, 2.8)), anchor: "south", component[Wayland\ clients])
    line("andlify.north", (rel: "clients.south", to: (+0.8, 0)), mark: (end: ">"))
    line("andlify.north", (rel: "clients.south", to: (+0.0, 0)), mark: (end: ">"))
    line("andlify.north", (rel: "clients.south", to: (-0.8, 0)), mark: (end: ">"))
    // left
    content(
      name: "socket",
      (rel: "storage.south", to: (-distance_in_right, 1.2)),
      anchor: "south",
      component[UNIX socket\ #text(size: 0.7em)[(wayland-1)]],
    )
    content(
      name: "service_r",
      ("clients.west", "-|", "socket.north"),
      component(stack(dir: ltr, spacing: 0.15em, image(
        "img/android.svg",
        height: 1.1em,
      ))[*Service*]),
    )
    rect-around(
      "storage",
      "andlify",
      "clients",
      "service_r",
      "socket",
      padding: (x: 0.5, bottom: 0.1, top: 0.5),
      stroke: 2pt + green,
      name: "yabe-xreal-client",
    )
    // process wrap
    rect-around(
      "andlify",
      "clients",
      padding: (bottom: 0.16, rest: 0.3),
      stroke: (
        paint: blue,
        dash: "dashed",
      ),
    )
    rect-around(
      "service_r",
      "socket",
      padding: (bottom: 0.16, rest: 0.3),
      stroke: (
        paint: blue,
        dash: "dashed",
      ),
    )

    line(
      "clients.west",
      (rel: (-2.6, 0)),
      ("socket.east", "-|", (rel: (0, 0))),
      "socket.east",
      name: "connect",
      mark: (end: ">"),
    )
    content((rel: "connect.0", to: (-1.5, 0.4)), text(size: .6em)[connect()])

    line("socket", "service_r.south", name: "send_fd0", mark: (end: ">"))
    content((rel: "send_fd0.mid", to: (0.2, 0.03)), anchor: "west", text(
      size: .6em,
      align(center)[#set par(leading: 0.08em)
        accept()\ +\ #text(1.12em)[send fd]],
    ))
    line(
      "service_r.west",
      (rel: (-2.9, 0)),
      ((), "|-", "service_l.east"),
      "service_l.east",
      name: "send_fd1",
      mark: (end: ">"),
    )
    content((-1.2, 4.8), align(center, text(
      size: .7em,
    )[ParcelFD\ via Binder]))

    line(
      (
        "service_l.north",
        "-|",
        (rel: (-3.4, 0)),
      ),
      ("compositor.south", "-|", ()),
      name: "send_fd2",
      mark: (end: ">"),
    )
    content((rel: "send_fd2.mid", to: (-0.25, -0.15)), anchor: "east", align(right, text(
      size: .9em,
    )[#text(size: 0.8em)[create]\ wl_client]))

    line(
      "andlify",
      "rootfs",
      mark: (end: ">"),
      name: "extract",
    )
    content((rel: "extract.0", to: (0.2, -0.9)), anchor: "west", text(
      size: 0.65em,
    )[extract\ tar.zst file])

    line(
      (rel: "compositor.south", to: (-2.2, 0)),
      ("unity.north", "-|", ()),
      name: "draw",
      mark: (end: ">"),
    )
    content((rel: "draw", to: (-0.3, 0)), anchor: "east", align(right, text(
      .7em,
    )[draw\ #text(gray, 0.8em)[(OpenGL)]]))

    line(
      (rel: "unity.north", to: (-1.6, 0)),
      ("compositor.south", "-|", ()),
      name: "input_events",
      mark: (end: ">"),
    )
    content((rel: "input_events.0", to: (0.3, 0.7)), anchor: "west", align(left, text(
      size: .7em,
    )[input events]))

    line(
      "yabe-xreal-client.north",
      (rel: (0, 0.5)),
      ((rel: (0, 0)), "-|", "compositor.north"),
      "compositor.north",
      name: "xreal-client2compositor",
      mark: (end: ">"),
    )
    content(
      (rel: "xreal-client2compositor.mid", to: (0.0, 0.5)),
      text(size: 0.7em)[send config & keymap files],
    )
  })
  #place(bottom + left, dy: 0.9cm, text(
    size: 0.71em,
    fill: gray1,
  )[※青破線はプロセスをまとめたもの。UNIX socketを作成するプロセスとAndlifyが作るプロセスは別\ 　(Andlify は ptrace() を使って疑似chrootを実現しているため)])
]
#template_center(
  upper: [
    == 3Dアプリ
    - Waylandプロトコルの拡張である*Zwinプロトコル*を使用 // not "z"win
      - 我々が2022年度の未踏アドバンストにて開発
      - Wayland自体は2Dアプリ専用のプロトコルなので拡張が必要
    - 頂点情報・当たり判定・テクスチャ等を渡すプロトコル
  ],
  caption: [https://github.com/zwin-project],
  image(width: 50%, "img/zwin.svg"),
)

#template_basic[
  #set par(leading: 0.4em)
  #show list: e => {
    show list: set text(0.84em)
    show list: set list(spacing: 0.70em)
    e
  }
  #set list(spacing: 1.1em)
  == 今後
  - 実装していないプロトコルが山ほどある！
    - linux-dmabuf, image-copy-capture, primary-selection, \ xdg-decoration, session-management, ...
    - 実装しなくても動くが、実装すると機能が増える
  - Andlifyの改善
    - 高速化、エミュレートできていないもの（音声、ptrace等）の実装
  - より使いやすい*作業環境の構築を支援する機能*の実装
    - 曲面ウィンドウ、xR版Alt + Tab#footnote(text(0.77em)[たとえば視界外のウィンドウなど、2Dデスクトップのように単にウィンドウを前面に移動してアクティブ化するだけではあんまり意味がない])、\ もっと高機能なウィンドウグループ、...
]
#template_basic[
  == まとめ
  - *PC不要、#text(green)[HMDのみ]*でLinuxアプリの\ *ウィンドウをxR空間に配置*できるツールを作成
  - #text(green)[*3Dアプリの実行基盤*]を提供、2D/3Dアプリの双方で\ コピーアンドペーストのような連携が可能
  - LinuxとAndroidとの差を吸収するレイヤーAndlifyにより\ #text(green)[*ふつうのLinuxアプリがHMD上で動作*]

  #v(10mm)
  #align(center, text(
    1.46em,
  )[*#link("https://yabe-org.github.io")[yabe-org.gihub.io] にてOSSとして公開中！*])
]

#template_center(text(3em)[補足])
#template_basic[
  == 事前審査から1次審査までの変更点
  - Andlifyにおいてuid=1000をエミュレートするようにした
    - rootとして起動できない一部のソフトウェアを\ 起動できるようになった
  - 日本語入力に対応（text-input-v3 & input-method-v2を実装）
  - ウィンドウのリサイズハンドルを実装（設定により変更化）
  - ウィンドウ下部にデコレーションを表示、\ ドラッグしてウィンドウを移動可
]
#template_basic[
  == 1次審査からの変更点
  #columns(
    [
      #set text(0.68em)
      - wl_surface.damage() に対応、変更箇所のみテクスチャを更新できるようにした
      - Clang Thread Safety Analysisを導入
      - 設定ファイル変更時の自動読み込みを追加
      - dispatcher追加：recenter(), reset_ray()
      - プロトコル実装：xdg-foreign,\ pointer-constraints, relative-pointer
      - xdg_toplevel.set_parent() に対応
      - イベントに応じて関数を呼べる\ 設定項目を追加
        - コンポジタ起動時にアプリを起動するなど
      - ウィンドウグループ内ウィンドウの\ 取り外し・リサイズに対応
      - Andlifyの高速化
      - Androidの /sdcard, /storageを\ 読み書きできるようにした
      - 子SceneNode上にカーソルがあるとき\ 表示がおかしくなる問題を修正
      - 特定状況でキーバインドが複数発火する\ 問題を修正
      - IMEのポップアップが他ウィンドウに隠れる問題を修正
    ],
  )
]

#template_center(
  upper: [== モニタの枚数が少ない！],
  caption: [せまいよ～泣],
  image("img/narrow.jpg"),
)
#template_basic[
  *xR* #footnote(text(0.88em)[eXtended Reality の略だと言われている。xはプレースホルダとしての存在だと思っているので正直あんまり支持していない])：これら↓を包括する概念
  #stack(
    spacing: 7mm,
    ..(
      ("VR", "仮想現実", "Virtual Reality", [ユーザーが仮想的な世界に入り込む]),
      ("AR", "拡張現実", "Augmented Reality", [現実世界のモノに重なる形で\ 仮想的な情報を表示]),
      (
        "MR",
        "複合現実",
        "Mixed Reality",
        [現実の要素と仮想オブジェクトが\ 協調して動作 and/or 表示],
      ),
    ).map(e => box(stroke: 2pt + white, inset: 4mm, radius: 3pt, grid(
      rows: 2,
      columns: (30mm, 1fr, 50%),
      column-gutter: 5mm,
      row-gutter: 3.5mm,
      grid.cell(rowspan: 2, align(center, text(2.4em, green, weight: "extrabold", e.at(0)))),
      grid.cell(x: 1, text(1.10em, e.at(1))),
      grid.cell(x: 1, text(0.85em, gray, e.at(2))),
      grid.cell(rowspan: 2, align(horizon, par(leading: 0.4em, text(0.9em, e.at(3))))),
    ))),
  )
]

#template_center(
  upper: [== 3Dアプリ],
  caption: [1つのアプリが*空間を占有*→#text(red)[*都度アプリの切り替え*]が発生\
    #text(0.82em)[PCならウィンドウを並べて作業するのは当たり前なのに……]
  ],
  [
    #set image(width: 123mm)
    #stack(
      dir: ltr,
      spacing: 6mm,
      image("img/immersed.jpg"),
      cetz.canvas({
        import cetz.draw: *
        line((0, 0), (2.3, 0), stroke: 6pt + white, mark: (start: ">", end: ">", scale: 1.5))
      }),
      stack(spacing: 4mm, image("img/vrchat.jpg"), text(
        0.5em,
        gray,
      )[#show link: set underline(stroke: 0.5pt)
        https://store.steampowered.com/app/438100/VRChat/]),
    )
  ],
)

#template_center(
  upper: [
    == `compositor`
    #text(0.82em)[複数クライアントで共通して使うために]*静的ライブラリとして開発*
  ],
  cetz.canvas({
    import cetz.draw: *
    set-style(stroke: 2pt + white, mark: (end: ">", scale: 2))
    content(name: "xreal", (0, +2), component[xreal])
    content(name: "openxr", (0, -2), component[openxr])
    content(name: "c", (20, 0), component[compositor])

    line(name: "xreal2c", "xreal.east", ("xreal.east", "-|", "c.north"), "c.north")
    content((rel: "xreal2c", to: (-2.5, 1.7)), box(width: 180mm, text(0.8em)[
      - Unityが作ったOpenGLコンテキスト
      - グラスが接続されたスマホ上のタッチジェスチャ
    ]))
    line(name: "openxr2c", "openxr.east", ("openxr.east", "-|", "c.south"), "c.south")
    content((rel: "openxr2c", to: (-2.5, -2.1)), box(width: 180mm, text(0.8em)[
      - EGLにより作ったOpenGLコンテキスト
      - Bluetoothマウス・キーボードからの入力
    ]))
  }),
)

#template_center(
  upper: [
    == Andlify
    #show enum: set par(spacing: 0.9em)
    + tarball形式のLinux環境を展開
    Arch Linux ARMベースの*Linuxディストリビューションを同梱*\
    #text(0.912em)[(QEMUを用いて*x86_64環境でもこれをビルドできるシステム*も作成)]
  ],
  caption: text(0.8em)[左：ビルド用Makefile、右：QEMUによるビルドのようす],
  box(stroke: white + 1pt, inset: 1mm, image(image_clip(path("img/rootfs-builder.jpg"), (
    bottom: 450,
  )))),
)
#template_basic[
  == Andlify
  chown() 等による所有者情報のエミュレート
  - Androidアプリなので `/etc/passwd` の所有者をrootにする\ といった所有権管理ができない！
    - #text(0.81em)[アプリごときが`chown root:root $dir`できたら困るのは当然だが……]
  - デフォルトのユーザーを1000:1000とみなしている
  - *デバイス番号・inodeごとに所有者・パーミッションを記録*、\ ジャーナルによる永続化
]
#template_basic[
  == Andlify：既知の問題
  #set list(spacing: 0.9em)
  *アプリがGPUを使えない*
  - #text(0.92em)[Snapdragon搭載のAndroid環境ではGPUが `/dev/kgsl-3d0` にある]
  - Arch Linux ARMが提供するMesaは：
    - #text(red)[*kgslバックエンドが有効になっていない*]
    - XREAL {Beam Pro,AURA} の#text(red)[*GPUにまだ対応していない*]#footnote(text(0.95em)[Arch Linux ARMがまだ追従していない26.3.0にはXREAL Beam ProのGPUサポートが追加されているらしい])
  - このせいで*Blenderが信じられないほど遅い*
  - #text(0.85em)[GPUは待てばサポートされるはずだが、\ kgsl対応は自前ビルドしないとだめそう……]
]

#for i in range(2) {
  template_center(upper: [== 通常のLinuxデスクトップ環境], [
    #cetz.canvas({
      import cetz.draw: *
      set-style(stroke: white + 2pt, mark: (end: ">", scale: 2))

      content(name: "linux", (0, -1.4), box(stroke: 3pt + green, inset: (
        x: 11cm,
        y: 0.4cm,
      ))[Linux kernel])
      content(
        name: "storage",
        (0, 0),
        anchor: "south",
        box(
          stroke: (paint: white, thickness: 3pt, dash: "densely-dashed"),
          inset: (x: 4.3cm, top: 3cm, bottom: 0.4cm),
          align(
            center,
            [storage],
          ),
        ),
      )
      content(
        name: "socket",
        (0, 1.4),
        anchor: "south",
        box(
          stroke: 3pt + green,
          inset: (
            x: 0.2cm,
            y: 0.25cm,
          ),
          align(center)[UNIX socket\ #text(size: 0.7em)[(\$XDG_RUNTIME_DIR/wayland-1)]],
        ),
      )

      let distance_lr = 8
      content(
        name: "compositor",
        (-distance_lr, 6),
        component(stack(
          dir: ltr,
          spacing: 0.3em,
          image(
            "img/wayland.png",
            height: 1.5em,
          ),
          align(horizon)[Wayland compositor],
        )),
      )
      content(
        name: "clients",
        (+distance_lr, 6),
        component[Wayland clients],
      )

      // socket line
      line(
        (rel: "compositor.south", to: (-2, 0)),
        ((rel: (0, 2)), "|-", "socket.west"),
        "socket.west",
      )
      content((-8.2, 3.7), text(size: 0.8em, par(leading: 0.3em)[bind()\ accept()]))

      line(
        (rel: "clients.south", to: (2, 0)),
        ((rel: (0, 2)), "|-", "socket.east"),
        "socket.east",
      )
      content((8.1, 3.3), align(right, text(size: 0.8em, par(leading: 0.3em)[connect()])))

      // Linux to(2) Compositor
      line(name: "l2c", (rel: "linux.north", to: (-11, 0)), (
        "compositor.south",
        "-|",
        (rel: (0, 0)),
      ))
      content((rel: (0.3, -4.0)), anchor: "west", text(
        size: 0.8em,
      )[input events\ #text(size: 0.8em)[(libinput etc)]])

      line(name: "c2l", (rel: "compositor.south", to: (-3.6, 0)), (
        "linux.north",
        "-|",
        (rel: (0, 0)),
      ))
      content((rel: "c2l.mid", to: (-0.3, 0)), anchor: "east", text(size: 0.8em)[draw])

      line(name: "exec_clients", (rel: "linux.north", to: (10.7, 0)), (
        "clients.south",
        "-|",
        (rel: (0, 0)),
      ))
      content((rel: "exec_clients.mid", to: (1.6, 0)), [exec()])
    })
  ])

  if i == 1 {
    set text(size: 70pt)
    place(center + horizon, dx: 124mm, dy: 5mm, emoji.crossmark)
  }
}
#for i in range(2) {
  template_center(upper: [== 初期の構想], [
    #cetz.canvas({
      import cetz.draw: *
      set-style(stroke: white + 2pt, mark: (end: ">", scale: 2))

      let distance_lr = 7
      content(
        (-distance_lr, 0),
        text(fill: green, strong[Compositor App]),
      )
      content(
        name: "compositor",
        (-distance_lr, 8),
        component(stack(
          dir: ltr,
          spacing: 0.3em,
          image(
            "img/wayland.png",
            height: 1.5em,
          ),
          align(horizon)[Wayland compositor],
        )),
      )

      content(
        (+distance_lr, 0),
        text(fill: green, strong[Client App]),
      )
      content(
        name: "storage",
        (distance_lr, 0.8),
        anchor: "south",
        box(
          stroke: (paint: white, thickness: 2pt, dash: "densely-dashed"),
          inset: (x: 4.7cm, top: 3.3cm, bottom: 0.4cm),
          align(
            center,
            [storage],
          ),
        ),
      )
      content(
        name: "socket",
        (distance_lr, 2.2),
        anchor: "south",
        box(
          stroke: 2pt + green,
          inset: (
            x: 0.2cm,
            y: 0.25cm,
          ),
          align(
            center,
          )[UNIX socket\ #text(size: 0.55em)[(/data/user/0/com.example.b/files/wayland-1)]],
        ),
      )
      content(
        name: "clients",
        (+distance_lr, 8),
        component[Wayland clients],
      )

      line((0, -1.5), (0, 10), stroke: 2pt, mark: none)

      line(
        (rel: "compositor.south", to: (-2, 0)),
        ((rel: (0, 2)), "|-", "socket.west"),
        "socket.west",
      )
      content((-7.2, 4.3), text(size: 0.8em, par(leading: 0.3em)[bind()\ accept()]))

      line(
        name: "client_connect",
        "clients.south",
        "socket.north",
      )
      content((rel: "client_connect.mid", to: (0.3, 0.3)), anchor: "west", align(right, text(
        size: 0.8em,
        par(
          leading: 0.3em,
        )[connect()],
      )))
    })
  ])
  if i == 1 {
    set text(size: 70pt)
    place(center + horizon, dx: -7.8cm, dy: 0.2cm, emoji.crossmark)
  }
}
#template_basic[
  == 制約
  - Androidアプリは*他アプリのストレージにアクセスできない*
    - #text(
        size: 0.9em,
      )[`com.example.a` は `/data/user/0/com.example.a/files/`に\ アクセスできるが、`/data/user/0/com.example.b/files/`にはアクセスできない]
  - WaylandはUNIXソケットを介して通信するため\ *ストレージへのアクセスは必須*
    - UNIX abstract socket経由の通信を可能にするパッチは\ セキュリティ上の懸念から却下されている#footnote[https://gitlab.freedesktop.org/wayland/wayland/-/issues/111#note_217123]
]
#template_basic[
  == じゃあUNIXソケットをBinderで送れば？
  #text(
    0.85em,
  )[（クライアントアプリが作ったUNIXソケットのfdを\ コンポジタアプリがaccept()してfdを受け取ればいいのでは?）]

  #stack(
    dir: ltr,
    spacing: 3mm,
    [→],
    [*他のアプリが作ったUNIXソケットに対しては\ accept() が呼べない*（実証済み）],
  )
]
#template_center(
  upper: [
    == 変換レイヤー入れたら遅くならないの？
    #text(1.5em, red)[*遅い*] です……特にファイルI/Oが遅いらしい\
    が、以前がんばって高速化した↓おかげでかなり快適になった
  ],
  caption: [#set text(0.75em, gray1)
    #show raw: set text(0.6em, gray1)
    #align(top, stack(
      dir: ltr,
      spacing: 3mm,
      [※],
      [#h(-1.0em)`time dd if=/dev/zero of=/dev/null bs=1 count=100000` による比較。\ 改善前は40～58秒だったが、 改善後は0.5秒くらいになった],
    ))
  ],
  image("img/speedup-tweet.jpg", width: 240mm),
)
#template_basic[
  == 未踏アドバンストでの開発成果との差異は？
  - #text(green)[*ウィンドウのストリーミングを行わない*]
  - XREALグラスにも対応
  - zen #footnote[Zwinプロトコルのリファレンス実装であるWaylandコンポジタ]は2Dデスクトップ環境も提供するが、\ yabeは3D環境のみ
  - zenはCだがyabeはC++
    - *コードの再利用は殆どなし*#text(0.8em, gray)[ (zwn_shmあたりのみ再利用)]
  開発成果の1つである*プロトコル自体はそのまま使用*
]
#template_basic[
  == Why Wayland (not X11)?
  - ZwinプロトコルがWayland前提だから
    - *#text(green)[プロトコルを拡張できる]という良さ*がWaylandにはある
  - 未踏アドバンスト等で経験がある
  - かなり普及してきている
    - Waylandで起動できないクライアントの話を聞く機会が\ 昔より少なくなってきた気がしている
]
#template_basic[
  == Why not wlroots?
  - C言語すぎる
    - コンポジタはC++で書きたかった
  - wlrootsの抽象化ってあんまりうれしくない（主観）
  - 破壊的変更に苦労した過去がある
    - Zwinでは更新に追従できなかったためwlrootsの\ バージョンを固定してビルドするようになっている
]
#template_basic[
  == Why C++?
  - C言語は言語仕様が薄すぎる
    - クラスやラムダ式が欲しかった（これ以外にもたくさんある）// autoとかね
  - STLがありがたい
  - 正直Rustで書きたかったが、Androidと組み合わせる際に\ Rust特有の問題でつまずきたくなかった
    - CMakeならさっくりできることを確認済みなので
    - Rustで書きたいよ～泣
]
#template_basic[
  == Why Meson?
  - Wayland周辺のプロジェクトはMesonを使う慣習がある
  - CMakeのほうがAndroid NDKとの相性が良いだろと思ったが、\ どうせWaylandをビルドするのにMesonを使う必要があるので\ 本体もMesonにしてしまえば良いだろう
]
#template_basic[
  == Why not PRoot / fakeroot?
  - GPLだから
  - tarball展開まで組み込みたかった
  - Termax + PRoot環境のGUIはX11であると理解している
    - Waylandを使いたかったのでそのまま流用は不可
]
