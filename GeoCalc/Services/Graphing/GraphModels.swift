import Foundation

struct GraphPoint: Identifiable {
    let id = UUID()
    let x: Double
    let y: Double
}

struct GraphViewport: Equatable {
    var xMin: Double = -10
    var xMax: Double = 10
    var yMin: Double = -10
    var yMax: Double = 10

    var xRange: Double { xMax - xMin }
    var yRange: Double { yMax - yMin }
    var centerX: Double { (xMin + xMax) / 2 }
    var centerY: Double { (yMin + yMax) / 2 }

    static let `default` = GraphViewport()

    mutating func zoom(by factor: Double) {
        let cx = centerX
        let cy = centerY
        let newXRange = xRange * factor
        let newYRange = yRange * factor
        xMin = cx - newXRange / 2
        xMax = cx + newXRange / 2
        yMin = cy - newYRange / 2
        yMax = cy + newYRange / 2
    }

    mutating func pan(dx: Double, dy: Double) {
        xMin += dx
        xMax += dx
        yMin += dy
        yMax += dy
    }
}

enum GraphFunction: String, CaseIterable, Identifiable {
    case linear = "y = x"
    case quadratic = "y = x²"
    case cubic = "y = x³"
    case sine = "y = sin(x)"
    case cosine = "y = cos(x)"
    case squareRoot = "y = √x"
    case absolute = "y = |x|"

    var id: String { rawValue }

    func evaluate(_ x: Double) -> Double? {
        switch self {
        case .linear: return x
        case .quadratic: return x * x
        case .cubic: return x * x * x
        case .sine: return sin(x)
        case .cosine: return cos(x)
        case .squareRoot:
            guard x >= 0 else { return nil }
            return sqrt(x)
        case .absolute: return abs(x)
        }
    }
}
