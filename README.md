# [afterlight / 余光](https://afterlight.trap.show/)

メディア編集デザイニング（LAW.X314）「時間と空間の余白」のための映像作品。59.5秒、1920 × 1080、24 fps。

朝の廊下で Space を押すと本編が始まります。上映後は夜の廊下が続きます。

| キー | 操作 |
| --- | --- |
| F | 全画面表示 |
| Space | 再生・一時停止 |
| R | 一時停止中または上映後に朝へ戻る |
| Esc | 全画面解除 |

## 配信

NeoShowcase の Runtime で Dockerfile をビルドし、Caddy がポート 80 で `/public` を配信します。
本編と朝・夜のループは [v105](https://github.com/uni-kakurenbo/univ-2026-LAW.X314-afterlight/releases/tag/v105) から取得し、ビルド時に SHA-256 を照合します。

## 素材

ピアノは Alexander Holm の [Salamander Grand Piano v3](https://github.com/sfzinstruments/SalamanderGrandPiano)（[CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)）を使用。[Tone.js 配布の単音](https://github.com/Tonejs/audio/tree/master/salamander)の音高、長さ、強弱、音色、残響を調整し、フレーズを構成しました。

環境音・効果音と木材のテクスチャを含むクレジットは本編 MP4 のメタデータに収録しています。
