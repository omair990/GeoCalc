import Foundation

protocol UnitConversionServiceProtocol {
    func convert(_ value: Double, from source: ConversionUnit, to target: ConversionUnit) -> Double?
}

struct UnitConversionService: UnitConversionServiceProtocol {
    func convert(_ value: Double, from source: ConversionUnit, to target: ConversionUnit) -> Double? {
        if source == target { return value }

        // Temperature has special handling
        if isTemperature(source) && isTemperature(target) {
            return convertTemperature(value, from: source, to: target)
        }

        // For other units, convert to base unit then to target
        guard let sourceToBase = factorToBase(source),
              let targetToBase = factorToBase(target) else {
            return nil
        }
        let baseValue = value * sourceToBase
        return baseValue / targetToBase
    }

    private func isTemperature(_ unit: ConversionUnit) -> Bool {
        unit == .celsius || unit == .fahrenheit || unit == .kelvin
    }

    private func convertTemperature(_ value: Double, from source: ConversionUnit, to target: ConversionUnit) -> Double {
        // Convert to Celsius first
        let celsius: Double
        switch source {
        case .celsius: celsius = value
        case .fahrenheit: celsius = (value - 32) * 5.0 / 9.0
        case .kelvin: celsius = value - 273.15
        default: return value
        }

        // Convert from Celsius to target
        switch target {
        case .celsius: return celsius
        case .fahrenheit: return celsius * 9.0 / 5.0 + 32
        case .kelvin: return celsius + 273.15
        default: return value
        }
    }

    private func factorToBase(_ unit: ConversionUnit) -> Double? {
        switch unit {
        // Length (base: meters)
        case .meters: return 1
        case .kilometers: return 1000
        case .centimeters: return 0.01
        case .millimeters: return 0.001
        case .miles: return 1609.344
        case .yards: return 0.9144
        case .feet: return 0.3048
        case .inches: return 0.0254

        // Weight (base: kilograms)
        case .kilograms: return 1
        case .grams: return 0.001
        case .milligrams: return 0.000001
        case .pounds: return 0.453592
        case .ounces: return 0.0283495
        case .tonnes: return 1000

        // Area (base: square meters)
        case .squareMeters: return 1
        case .squareKilometers: return 1_000_000
        case .squareFeet: return 0.092903
        case .squareMiles: return 2_589_988
        case .hectares: return 10_000
        case .acres: return 4046.86

        // Speed (base: m/s)
        case .metersPerSecond: return 1
        case .kilometersPerHour: return 1.0 / 3.6
        case .milesPerHour: return 0.44704
        case .knots: return 0.514444

        // Temperature handled separately
        case .celsius, .fahrenheit, .kelvin: return nil
        }
    }
}
