import Foundation
import Testing
@testable import WristbitsKit

private let london = TimeZone(identifier: "Europe/London")!

private func date(_ iso: String) -> Date {
    ISO8601DateFormatter().date(from: iso)!
}

@Test func formatsWeekdayAndDayMonth() {
    let big = BigDate(date("2026-12-27T17:20:00Z"), timeZone: london)
    #expect(big.weekday == "SUN")
    #expect(big.dayMonth == "27/12")
    #expect(big.spoken == "Sunday 27 December")
}

@Test func padsSingleDigitsAndPutsTheDayFirst() {
    #expect(BigDate(date("2027-02-01T12:00:00Z"), timeZone: london).dayMonth == "01/02")
}

@Test func timeIsAlways24Hour() {
    #expect(BigDate.time(date("2026-12-27T17:05:00Z"), timeZone: london) == "17:05")
    #expect(BigDate.time(date("2026-12-27T00:05:00Z"), timeZone: london) == "00:05")
}

@Test func usesTheGivenTimeZone() {
    let instant = date("2026-12-27T23:30:00Z")
    #expect(BigDate(instant, timeZone: london).dayMonth == "27/12")
    #expect(BigDate(instant, timeZone: TimeZone(identifier: "Asia/Tokyo")!).dayMonth == "28/12")
}

@Test func changesAtMidnightAcrossTheNewYear() {
    let changes = BigDate.changes(from: date("2026-12-31T10:00:00Z"), days: 2, timeZone: london)
    #expect(changes == [
        date("2026-12-31T10:00:00Z"), date("2027-01-01T00:00:00Z"), date("2027-01-02T00:00:00Z"),
    ])
    #expect(changes.map { BigDate($0, timeZone: london).dayMonth } == ["31/12", "01/01", "02/01"])
}

@Test func changesAtLocalMidnightWhenTheClocksChange() {
    // Forward on 28 March 2027, back on 31 October 2027.
    #expect(BigDate.changes(from: date("2027-03-27T12:00:00Z"), days: 2, timeZone: london).dropFirst()
        == [date("2027-03-28T00:00:00Z"), date("2027-03-28T23:00:00Z")])
    #expect(BigDate.changes(from: date("2027-10-30T12:00:00Z"), days: 2, timeZone: london).dropFirst()
        == [date("2027-10-30T23:00:00Z"), date("2027-11-01T00:00:00Z")])
}
