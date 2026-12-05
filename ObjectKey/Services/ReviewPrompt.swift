import Foundation
import ObjectKeyCore

/// 앱스토어 리뷰 요청 기록. 언제, 어느 버전에서 물었는지만 기기에 남긴다.
/// 물을지 말지는 Core의 ReviewAsk가 정하고, 창을 띄울지는 마지막에 Apple이 정한다.
@MainActor
enum ReviewPrompt {
    private static let askedAtKey = "reviewPrompt.askedAt"
    private static let askedVersionKey = "reviewPrompt.askedVersion"

    /// 지금 물어야 하면 물은 것으로 기록하고 true를 돌려준다.
    static func claim(streakAfter: Int, isQuit: Bool, now: Date = .now) -> Bool {
        #if DEBUG
        // UI 테스트 화면을 리뷰 창이 가리지 않게 한다.
        if DemoData.isEnabled { return false }
        #endif
        let defaults = UserDefaults.standard
        let version = UpdateCheck.current
        guard ReviewAsk.shouldAsk(streakAfter: streakAfter, isQuit: isQuit,
                                  lastAsked: defaults.object(forKey: askedAtKey) as? Date,
                                  lastAskedVersion: defaults.string(forKey: askedVersionKey),
                                  currentVersion: version, now: now) else { return false }
        defaults.set(now, forKey: askedAtKey)
        defaults.set(version, forKey: askedVersionKey)
        return true
    }
}
