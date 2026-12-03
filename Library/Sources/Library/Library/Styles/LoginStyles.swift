import KDS
import UIKit

public func applyLoginRootStackViewStyle(_ stackView: UIStackView, useLargerMargins: Bool) {
  stackView.isLayoutMarginsRelativeArrangement = true
  stackView.layoutMargins = useLargerMargins ?
    .init(topBottom: Styles.grid(5), leftRight: Styles.grid(20)) :
    .init(topBottom: Styles.grid(2), leftRight: Styles.grid(4))
}
