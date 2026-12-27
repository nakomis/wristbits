import Foundation
import SwiftUI
import Testing
@testable import WristbitsKit

/// The furthest any visible pixel is from the centre, as a fraction of the slot's radius.
/// Over 1 means the circular slot would clip it.
@MainActor private func reach(_ date: BigDate) throws -> Double {
    let side = 200
    let renderer = ImageRenderer(content: BigDateView(date: date)
        .frame(width: 200, height: 200).padding(50))
    let image = try #require(renderer.cgImage)
    let width = side + 100
    var pixels = [UInt8](repeating: 0, count: width * width * 4)
    let context = try #require(CGContext(
        data: &pixels, width: width, height: width, bitsPerComponent: 8, bytesPerRow: width * 4,
        space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: width))
    let centre = Double(width) / 2
    var furthest = 0.0
    for y in 0..<width {
        for x in 0..<width where pixels[(y * width + x) * 4 + 3] > 64 {
            furthest = max(furthest, hypot(Double(x) + 0.5 - centre, Double(y) + 0.5 - centre))
        }
    }
    return furthest / (Double(side) / 2)
}

@MainActor @Test func noDateIsClippedByTheCircle() throws {
    let start = ISO8601DateFormatter().date(from: "2027-01-01T12:00:00Z")!
    var worst = (reach: 0.0, label: "")
    for day in 0..<365 {
        let date = BigDate(start.addingTimeInterval(Double(day) * 86_400), timeZone: .gmt)
        let reach = try reach(date)
        if reach > worst.reach { worst = (reach, "\(date.weekday) \(date.dayMonth)") }
    }
    print("Furthest reach: \(worst)")
    #expect(worst.reach <= 1, "\(worst.label) is clipped")
    // Guards against a blank render, and against leaving space unused.
    #expect(worst.reach > 0.9)
}
