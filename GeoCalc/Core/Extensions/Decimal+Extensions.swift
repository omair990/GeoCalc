import Foundation

extension Decimal {
    var doubleValue: Double {
        NSDecimalNumber(decimal: self).doubleValue
    }

    static func from(_ string: String) -> Decimal? {
        Decimal(string: string)
    }

    func rounded(toPlaces places: Int) -> Decimal {
        var result = Decimal()
        var mutableSelf = self
        NSDecimalRound(&result, &mutableSelf, places, .plain)
        return result
    }
}
