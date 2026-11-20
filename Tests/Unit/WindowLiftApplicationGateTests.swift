import AppKit
import XCTest

final class WindowLiftApplicationGateTests: XCTestCase {
    func testBackgroundRegularApplicationIsEligible() {
        XCTAssertTrue(WindowLiftAvoidanceController.applicationMeetsLiftRequirements(
            isActive: false,
            isTerminated: false,
            activationPolicy: .regular
        ))
    }

    func testBackgroundAccessoryApplicationIsEligible() {
        XCTAssertTrue(WindowLiftAvoidanceController.applicationMeetsLiftRequirements(
            isActive: false,
            isTerminated: false,
            activationPolicy: .accessory
        ))
    }

    func testTerminatedApplicationIsNotEligible() {
        XCTAssertFalse(WindowLiftAvoidanceController.applicationMeetsLiftRequirements(
            isActive: true,
            isTerminated: true,
            activationPolicy: .regular
        ))
    }

    func testProhibitedApplicationIsNotEligible() {
        XCTAssertFalse(WindowLiftAvoidanceController.applicationMeetsLiftRequirements(
            isActive: false,
            isTerminated: false,
            activationPolicy: .prohibited
        ))
    }
}
