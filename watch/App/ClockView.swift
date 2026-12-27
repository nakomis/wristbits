import SwiftUI
import WristbitsKit

/// HH:MM above the date, as wide as the screen allows.
struct ClockView: View {
    var body: some View {
        TimelineView(.everyMinute) { context in
            let date = BigDate(context.date)
            VStack(spacing: 0) {
                line(BigDate.time(context.date))
                line("\(date.weekday) \(date.dayMonth)")
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(BigDate.time(context.date)), \(date.spoken)")
        }
        .foregroundStyle(Color.wristbitsBlue)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }

    private func line(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 100, weight: .bold, design: .rounded))
            .monospacedDigit()
            .lineLimit(1)
            .minimumScaleFactor(0.2)
    }
}
