import XCTest
@testable import ObjectKeyCore

// 계층: Unit — 리뷰 요청 시점 규칙.
final class ReviewAskTests: XCTestCase {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)
    private func daysAgo(_ n: Int) -> Date { Calendar.current.date(byAdding: .day, value: -n, to: now)! }

    private func ask(streak: Int = 7, isQuit: Bool = false, lastAsked: Date? = nil,
                     lastVersion: String? = nil, version: String = "1.0.11") -> Bool {
        ReviewAsk.shouldAsk(streakAfter: streak, isQuit: isQuit, lastAsked: lastAsked,
                            lastAskedVersion: lastVersion, currentVersion: version, now: now)
    }

    func test_asksAtSevenDayStreak_whenNeverAsked() {
        XCTAssertTrue(ask(streak: 7))
        XCTAssertTrue(ask(streak: 30))
    }

    func test_doesNotAskBeforeSevenDays() {
        XCTAssertFalse(ask(streak: 6))
        XCTAssertFalse(ask(streak: 0))
    }

    func test_doesNotAskForQuitHabit() {
        XCTAssertFalse(ask(streak: 10, isQuit: true))
    }

    func test_asksOncePerVersion() {
        XCTAssertFalse(ask(lastAsked: daysAgo(200), lastVersion: "1.0.11", version: "1.0.11"))
    }

    func test_waitsBetweenAsks_evenAcrossVersions() {
        XCTAssertFalse(ask(lastAsked: daysAgo(119), lastVersion: "1.0.11", version: "1.0.12"))
        XCTAssertTrue(ask(lastAsked: daysAgo(120), lastVersion: "1.0.11", version: "1.0.12"))
    }
}
