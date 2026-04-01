import Foundation

@Observable
final class GeometryViewModel {
    var selectedCategory: ShapeCategory = .twoDimensional
    var selectedShape: GeometryShape = .circle
    var inputs: [ShapeInputField: String] = [:]
    var results: [GeometryResult] = []

    var shapesForCategory: [GeometryShape] {
        GeometryShape.allCases.filter { $0.category == selectedCategory }
    }

    func selectCategory(_ category: ShapeCategory) {
        selectedCategory = category
        selectedShape = shapesForCategory.first ?? .circle
        clearInputs()
    }

    func selectShape(_ shape: GeometryShape) {
        selectedShape = shape
        clearInputs()
    }

    func clearInputs() {
        inputs = [:]
        results = []
    }

    func calculate() {
        var numericInputs: [ShapeInputField: Double] = [:]
        for (field, value) in inputs {
            if let d = Double(value), d > 0 {
                numericInputs[field] = d
            }
        }
        results = GeometryCalculator.calculate(shape: selectedShape, inputs: numericInputs)
    }

}
