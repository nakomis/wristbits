import SwiftUI

public extension Color {
    /// Lighter than the system blue, for contrast against black.
    static let wristbitsBlue = Color(red: 0.25, green: 0.62, blue: 1.0)
}

/// Weekday above dd/mm, as large as a circular complication slot allows.
/// BigDateViewTests checks that no date is clipped by the circle.
public struct BigDateView: View {
    // Fractions of the slot's diameter, close to the largest that fit every date in the circle.
    // Making either line bigger means making the other smaller.
    static let weekdaySize = 0.34
    static let dayMonthSize = 0.305
    // Vertical centres, relative to the middle of the slot.
    static let weekdayCentre = -0.178
    static let dayMonthCentre = 0.098

    private let date: BigDate

    public init(date: BigDate) {
        self.date = date
    }

    public var body: some View {
        GeometryReader { proxy in
            let diameter = min(proxy.size.width, proxy.size.height)
            let centre = CGPoint(x: proxy.size.width / 2, y: proxy.size.height / 2)
            line(date.weekday, size: Self.weekdaySize * diameter)
                .position(x: centre.x, y: centre.y + Self.weekdayCentre * diameter)
            line(date.dayMonth, size: Self.dayMonthSize * diameter)
                .position(x: centre.x, y: centre.y + Self.dayMonthCentre * diameter)
        }
        .foregroundStyle(Color.wristbitsBlue)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(date.spoken)
    }

    private func line(_ text: String, size: Double) -> some View {
        Text(text)
            .font(.system(size: size, weight: .bold, design: .rounded))
            .fixedSize()
    }
}
