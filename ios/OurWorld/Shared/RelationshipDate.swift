import Foundation

enum RelationshipDate {
    // Relationship start date: 9 November 2026.
    static let start = Calendar(identifier: .gregorian).date(from: DateComponents(year: 2026, month: 11, day: 9))!

    static func daysTogether(asOf date: Date = .now) -> Int {
        let calendar = Calendar(identifier: .gregorian)
        let startDay = calendar.startOfDay(for: start)
        let today = calendar.startOfDay(for: date)
        return max(0, calendar.dateComponents([.day], from: startDay, to: today).day ?? 0)
    }
}
