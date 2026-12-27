import Foundation

/// A date as shown by the Big Date complication: always English weekdays and always dd/mm,
/// whatever region the watch is set to.
public struct BigDate: Equatable, Sendable {
    /// e.g. "SUN"
    public let weekday: String
    /// e.g. "27/12"
    public let dayMonth: String
    /// For VoiceOver, e.g. "Sunday 27 December"
    public let spoken: String

    public init(_ date: Date, timeZone: TimeZone = .current) {
        weekday = Self.format(date, "EEE", timeZone).uppercased()
        dayMonth = Self.format(date, "dd/MM", timeZone)
        spoken = Self.format(date, "EEEE d MMMM", timeZone)
    }

    /// `HH:mm`, always 24-hour.
    public static func time(_ date: Date, timeZone: TimeZone = .current) -> String {
        format(date, "HH:mm", timeZone)
    }

    /// When the complication has to change: `date` itself, then the start of each following day.
    public static func changes(from date: Date, days: Int, timeZone: TimeZone = .current) -> [Date] {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let today = calendar.startOfDay(for: date)
        // Calendar arithmetic, not 24-hour steps: days are 23 or 25 hours long when clocks change.
        return [date] + (1...max(days, 1)).compactMap {
            calendar.date(byAdding: .day, value: $0, to: today).map(calendar.startOfDay(for:))
        }
    }

    private static func format(_ date: Date, _ pattern: String, _ timeZone: TimeZone) -> String {
        let formatter = DateFormatter()
        // en_US_POSIX ignores the user's region and 12/24-hour settings.
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = timeZone
        formatter.dateFormat = pattern
        return formatter.string(from: date)
    }
}
