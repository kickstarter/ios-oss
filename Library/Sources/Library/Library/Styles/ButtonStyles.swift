import KDS
import UIKit

// See `Kickstarter-iOS/SharedViews/ViewModifiers/ButtonModifiers.swift` for the SwiftUI version of
// these styles. These files should be kept in sync.

// MARK: - Apple Pay

@available(
  *,
  deprecated,
  message: "This is a button style from our legacy design system. Instead, use KSRButtonStyle."
)
public let applePayButtonStyle: ButtonStyle = { button in
  let cornerRadius: CGFloat = Dimension.CornerRadius.small

  _ = roundedStyle(cornerRadius: cornerRadius)(button)
  button.isAccessibilityElement = true

  return button
}

// MARK: - Save

@available(
  *,
  deprecated,
  message: "This is a button style from our legacy design system. Instead, use KSRButtonStyle."
)
public func styleSaveButton(_ button: UIButton) {
  button.setTitle(nil, for: .normal)
  button.tintColor = LegacyColors.ksr_support_700.uiColor()
  button.setImage(image(named: "icon--heart-outline"), for: .normal)
  button.setImage(image(named: "icon--heart"), for: .selected)
  button.accessibilityLabel = Strings.Save_this_project()
}

// MARK: - Share

@available(
  *,
  deprecated,
  message: "This is a button style from our legacy design system. Instead, use KSRButtonStyle."
)
public func styleShareButton(_ button: UIButton) {
  button.setTitle(nil, for: .normal)
  button.setImage(Library.image(named: "icon--share"), for: .normal)
  button.tintColor = LegacyColors.ksr_support_700.uiColor()
  button.accessibilityLabel = Strings.dashboard_accessibility_label_share_project()
}
