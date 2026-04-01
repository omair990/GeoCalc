import Foundation

@Observable
final class ConverterViewModel {
    var selectedCategory: ConversionCategory = .length
    var sourceUnit: ConversionUnit = .meters
    var targetUnit: ConversionUnit = .feet
    var inputValue: String = ""
    var result: String = ""

    private let service: UnitConversionServiceProtocol

    init(service: UnitConversionServiceProtocol = UnitConversionService()) {
        self.service = service
    }

    var availableUnits: [ConversionUnit] {
        selectedCategory.units
    }

    func selectCategory(_ category: ConversionCategory) {
        selectedCategory = category
        let units = category.units
        sourceUnit = units[0]
        targetUnit = units.count > 1 ? units[1] : units[0]
        convert()
    }

    func swap() {
        let temp = sourceUnit
        sourceUnit = targetUnit
        targetUnit = temp
        convert()
    }

    func convert() {
        guard let value = Double(inputValue) else {
            result = ""
            return
        }
        if let converted = service.convert(value, from: sourceUnit, to: targetUnit) {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.maximumFractionDigits = 6
            formatter.minimumFractionDigits = 0
            result = formatter.string(from: NSNumber(value: converted)) ?? "\(converted)"
        } else {
            result = "—"
        }
    }
}
