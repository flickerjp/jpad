# App Store Connect — TinyRiff Pro（買い切り）

## 商品（2026-12-27 販売モデル変更：年額サブスク → 買い切り¥800、Tone決定）

| 項目 | 値 |
|------|-----|
| 種類 | 非消耗型（買い切り） |
| Product ID | `com.jflickeys.jchord.pro` |
| 価格 | ¥800 |
| アプリ表示名（ホーム画面） | **JChord MIDI**（`INFOPLIST_KEY_CFBundleDisplayName`） |

- App Store Connect で上記 Product ID の非消耗型商品を作成し、価格¥800を設定する必要がある（未作成の場合は購入不可）。
- 旧・年額サブスクリプション `com.jflickeys.jchord.pro.yearly`（JPad Yearly $4.99/年）は販売停止予定。ただし既存加入者（1名）の救済として、購入履歴がある人は解約・期限切れ後もPro扱いにする（アプリ側で `Transaction.all` の履歴を確認、2026-12-27 Tone承認）。
- 旧・非消耗型 `com.flickerproduct.jchord.pro` も Pro 判定の対象に含める。

## アプリ内実装

- `ProPurchaseService.oneTimeProductID` = 上記 Product ID（購入対象）。Pro判定の `productIDs` には買い切り・旧非消耗型・年額サブスクの3つを含む
- `Transaction.currentEntitlements` で Pro 判定
- 購入画面: ナビタイトル **TinyRiff Pro**（`pro.upgrade.title`）+ 価格行（StoreKit `displayPrice`）。自動更新の注記はなし（買い切り）
- シート chrome: iPad のみ外周白枠（[UI_DESIGN.md](UI_DESIGN.md)）
- TinyTone App Group 共有音色の読み込みは JPad Pro ではなく無料側に置く方針（[TINYTONE_APP_GROUP_SHARING.md](TINYTONE_APP_GROUP_SHARING.md)）

## 旧 Product ID

`com.flickerproduct.jchord.pro`（非消耗型）は使用しない。移行が必要な場合は Entitlement 側で旧 ID を `productIDs` に追加する。
