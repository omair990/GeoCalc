import Foundation

protocol NumberFormattingServiceProtocol {
    func format(_ value: Decimal, precision: Int, grouping: Bool) -> String
    var decimalSeparator: String { get }
}

final class NumberFormattingService: NumberFormattingServiceProtocol {
    private let locale: Locale

    init(locale: Locale = .current) {
        self.locale = locale
    }

    var decimalSeparator: String {
        locale.decimalSeparator ?? "."
    }

    func format(_ value: Decimal, precision: Int = 10, grouping: Bool = true) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .decimal
        formatter.usesGroupingSeparator = grouping
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = precision

        // Remove trailing zeros
        formatter.minimumFractionDigits = 0

        let number = NSDecimalNumber(decimal: value)
        return formatter.string(from: number) ?? "\(value)"
    }
}
