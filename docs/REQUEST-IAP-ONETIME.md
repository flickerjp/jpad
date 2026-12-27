# TinyRiff Pro課金を買い切りへ変更する依頼（2026-12-27 Tone指示）

> 状態（2026-12-27）：アプリ側コードは実装済み・ビルド成功（署名なしビルドで確認）。残りは App Store Connect で非消耗型商品 `com.jflickeys.jchord.pro`（¥800）の作成と、年額サブスクの販売停止（ToneのASCセッションが必要）。審査提出・TestFlightはしていない。

## 目的
Pro課金を、現在の年額サブスクリプションから、買い切り（非消耗型）¥800へ変更する。

## 現状（docs/APP_STORE_SUBSCRIPTION.md より）
- 自動更新サブスクリプション（年額）: Product ID `com.jflickeys.jchord.pro.yearly`（JPad Yearly $4.99/年）
- 実装: `JPad/Services/Purchases/ProPurchaseService.swift`（`yearlyProductID`）、`ProSubscriptionStatus.swift`、購入画面 `JPad/Features/Main/ProUpgradeSheet.swift`
- Pro判定は `Transaction.currentEntitlements`
- 旧・非消耗型ID `com.flickerproduct.jchord.pro` は「使用しない」と記録あり（ASC上に存在するか要確認）

## 変更内容
1. 非消耗型の買い切り商品（¥800）をProの商品にする。既存の非消耗型商品が使えるなら流用、無ければ新規Product IDで用意する（IDは実装時に決めて docs/APP_STORE_SUBSCRIPTION.md を更新）。
2. `ProPurchaseService` の対象商品を買い切りへ切り替える。Pro判定は currentEntitlements ベースを維持。
3. 既存の年額サブスク加入者への救済は下記「既存サブスク購入者（1名）の救済策」のとおり、購入履歴ベースで永久にPro扱いとする（2026-12-27 Tone承認）。
4. 購入画面の文言を買い切り前提に直す（「自動更新」等の注記を外し、買い切り¥800の表示にする。価格はStoreKitの displayPrice 表示を維持）。
5. App Store Connect側の作業（買い切り商品の作成・価格¥800設定・サブスクの販売停止など）は、ToneのASCセッションが必要な範囲を切り分けて報告する。審査提出・TestFlightはしない（実装とビルド確認まで）。

## 解説ページ側（済）
- flicker-jp.com のTinyRiff解説ページは先行して「料金」タブへ変更済み：基本無料、Proは買い切り¥800、セット上限100＋書き出し/読み込み＋AirDrop共有。

## 既存サブスク購入者（1名）の救済策
現時点で年額サブスクを購入している人が1名いる見込み。その人が解約するとProが失われる形にしないため、次を救済策とする：
- 年額サブスク（`com.jflickeys.jchord.pro.yearly`）の購入履歴がある人は、解約・期限切れの後もProのまま使える（永久グランドファザー）。
- 実装方法：Pro判定に `Transaction.currentEntitlements`（有効な権利）だけでなく、購入履歴（`Transaction.all` 等）で年額サブスクの取引が存在するかも加える。履歴に旧サブスクがあればProを付与する。
- これにより、買い切りへの移行で既存購入者が損をしない。対象は実質1名で、コストは買い切り¥800相当のみ。
