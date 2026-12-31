import Combine
@testable import Kickstarter_Framework
import XCTest

final class PPOProjectCardLifetimeTests: XCTestCase {
  func testRewardToggleDoesNotRetainViewModel() {
    weak var released: PPOProjectCardViewModel?
    do {
      let viewModel = PPOProjectCardViewModel(card: .authenticateCardTemplate)
      released = viewModel
    }

    XCTAssertNil(released)
  }

  func testRewardToggleSendsUpdate() {
    let viewModel = PPOProjectCardViewModel(card: .authenticateCardTemplate)
    let updated = self.expectation(description: "Reward status updated")
    let subscription = viewModel.handleEvent.sink { event in
      XCTAssertEqual(event, .updateRewardReceived(rewardReceived: true))
      updated.fulfill()
    }

    viewModel.rewardToggleTapped(toggleOn: true)

    withExtendedLifetime((viewModel, subscription)) {
      self.waitForExpectations(timeout: 2)
    }
  }
}
