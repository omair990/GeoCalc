import Foundation

enum ConversionCategory: String, CaseIterable, Identifiable {
    case length
    case weight
    case temperature
    case area
    case speed

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .length: "Length"
        case .weight: "Weight"
        case .temperature: "Temperature"
        case .area: "Area"
        case .speed: "Speed"
        }
    }

    var icon: String {
        switch self {
        case .length: "ruler"
        case .weight: "scalemass"
        case .temperature: "thermometer.medium"
        case .area: "square.dashed"
        case .speed: "speedometer"
        }
    }

    var units: [ConversionUnit] {
        switch self {
        case .length:
            return [.meters, .kilometers, .centimeters, .millimeters, .miles, .yards, .feet, .inches]
        case .weight:
            return [.kilograms, .grams, .milligrams, .pounds, .ounces, .tonnes]
        case .temperature:
            return [.celsius, .fahrenheit, .kelvin]
        case .area:
            return [.squareMeters, .squareKilometers, .squareFeet, .squareMiles, .hectares, .acres]
        case .speed:
            return [.metersPerSecond, .kilometersPerHour, .milesPerHour, .knots]
        }
    }
}

enum ConversionUnit: String, CaseIterable, Identifiable {
    // Length
    case meters, kilometers, centimeters, millimeters, miles, yards, feet, inches
    // Weight
    case kilograms, grams, milligrams, pounds, ounces, tonnes
    // Temperature
    case celsius, fahrenheit, kelvin
    // Area
    case squareMeters, squareKilometers, squareFeet, squareMiles, hectares, acres
    // Speed
    case metersPerSecond, kilometersPerHour, milesPerHour, knots

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .meters: "Meters"
        case .kilometers: "Kilometers"
        case .centimeters: "Centimeters"
        case .millimeters: "Millimeters"
        case .miles: "Miles"
        case .yards: "Yards"
        case .feet: "Feet"
        case .inches: "Inches"
        case .kilograms: "Kilograms"
        case .grams: "Grams"
        case .milligrams: "Milligrams"
        case .pounds: "Pounds"
        case .ounces: "Ounces"
        case .tonnes: "Tonnes"
        case .celsius: "Celsius"
        case .fahrenheit: "Fahrenheit"
        case .kelvin: "Kelvin"
        case .squareMeters: "Square Meters"
        case .squareKilometers: "Square Kilometers"
        case .squareFeet: "Square Feet"
        case .squareMiles: "Square Miles"
        case .hectares: "Hectares"
        case .acres: "Acres"
        case .metersPerSecond: "m/s"
        case .kilometersPerHour: "km/h"
        case .milesPerHour: "mph"
        case .knots: "Knots"
        }
    }

    var abbreviation: String {
        switch self {
        case .meters: "m"
        case .kilometers: "km"
        case .centimeters: "cm"
        case .millimeters: "mm"
        case .miles: "mi"
        case .yards: "yd"
        case .feet: "ft"
        case .inches: "in"
        case .kilograms: "kg"
        case .grams: "g"
        case .milligrams: "mg"
        case .pounds: "lb"
        case .ounces: "oz"
        case .tonnes: "t"
        case .celsius: "°C"
        case .fahrenheit: "°F"
        case .kelvin: "K"
        case .squareMeters: "m²"
        case .squareKilometers: "km²"
        case .squareFeet: "ft²"
        case .squareMiles: "mi²"
        case .hectares: "ha"
        case .acres: "ac"
        case .metersPerSecond: "m/s"
        case .kilometersPerHour: "km/h"
        case .milesPerHour: "mph"
        case .knots: "kn"
        }
    }
}
