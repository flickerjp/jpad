import Foundation
import StoreKit

struct ProSubscriptionPresentation {
  let trialHeadline: String?
  let annualPriceLine: String
  let trialDetailLine: String?
  let checkoutTrialHint: String?
  let purchaseButtonTitle: String
}

enum ProSubscriptionPresentationBuilder {
  static func make(for product: Product?, isIntroEligible: Bool) -> ProSubscriptionPresentation {
    guard let product else {
      return ProSubscriptionPresentation(
        trialHeadline: nil,
        annualPriceLine: L10n.string("pro.upgrade.annual_label"),
        trialDetailLine: nil,
        checkoutTrialHint: nil,
        purchaseButtonTitle: L10n.string("pro.upgrade.purchase_button_no_price")
      )
    }

    // 買い切りモデル: 価格は displayPrice のみ。期間・トライアル・自動更新の表現は使わない。
    return ProSubscriptionPresentation(
      trialHeadline: nil,
      annualPriceLine: product.displayPrice,
      trialDetailLine: nil,
      checkoutTrialHint: nil,
      purchaseButtonTitle: L10n.format("pro.upgrade.purchase_button", product.displayPrice)
    )
  }

}
