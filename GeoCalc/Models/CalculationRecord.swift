import Foundation

struct CalculationRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let expression: String
    let result: String
    let timestamp: Date
    var isPinned: Bool

    init(
        id: UUID = UUID(),
        expression: String,
        result: String,
        timestamp: Date = Date(),
        isPinned: Bool = false
    ) {
        self.id = id
        self.expression = expression
        self.result = result
        self.timestamp = timestamp
        self.isPinned = isPinned
    }
}
