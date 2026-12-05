import Foundation

/// 앱스토어 리뷰를 언제 부탁할지. 습관이 자리 잡은 기분 좋은 순간(7일 연속 완료 직후)에만 묻는다.
/// Apple도 1년에 3번까지만 창을 띄우지만, 우리 쪽에서도 같은 버전에서는 한 번, 그리고 넉 달에 한 번으로 줄인다.
public enum ReviewAsk {
    /// 이만큼 이어 간 날 묻는다. 스티커 기준(Milestones)에서 "다음 날도 할 확률이 크게 오르는 지점"과 같다.
    public static let streakDays = 7
    /// 한 번 물은 뒤 다시 묻기까지 최소 날 수.
    public static let minDaysBetween = 120

    public static func shouldAsk(streakAfter: Int, isQuit: Bool,
                                 lastAsked: Date?, lastAskedVersion: String?, currentVersion: String,
                                 now: Date = .now, calendar: Calendar = .current) -> Bool {
        // 끊기 습관의 기록은 저지른 날이라 기분 좋은 순간이 아니다.
        guard !isQuit, streakAfter >= streakDays else { return false }
        guard lastAskedVersion != currentVersion else { return false }
        guard let lastAsked else { return true }
        let days = calendar.dateComponents([.day], from: lastAsked, to: now).day ?? 0
        return days >= minDaysBetween
    }
}
