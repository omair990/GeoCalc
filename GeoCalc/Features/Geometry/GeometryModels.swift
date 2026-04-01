import Foundation

// MARK: - Shape Category

enum ShapeCategory: String, CaseIterable, Identifiable {
    case twoDimensional = "2D Shapes"
    case threeDimensional = "3D Shapes"

    var id: String { rawValue }
}

// MARK: - Geometry Shape

enum GeometryShape: String, CaseIterable, Identifiable {
    // 2D
    case circle
    case rectangle
    case square
    case triangle
    case trapezoid
    case parallelogram
    case ellipse
    case regularPolygon
    // 3D
    case sphere
    case cube
    case cylinder
    case cone
    case pyramid
    case rectangularPrism

    var id: String { rawValue }

    var category: ShapeCategory {
        switch self {
        case .circle, .rectangle, .square, .triangle, .trapezoid,
             .parallelogram, .ellipse, .regularPolygon:
            return .twoDimensional
        case .sphere, .cube, .cylinder, .cone, .pyramid, .rectangularPrism:
            return .threeDimensional
        }
    }

    var displayName: String {
        switch self {
        case .circle: "Circle"
        case .rectangle: "Rectangle"
        case .square: "Square"
        case .triangle: "Triangle"
        case .trapezoid: "Trapezoid"
        case .parallelogram: "Parallelogram"
        case .ellipse: "Ellipse"
        case .regularPolygon: "Regular Polygon"
        case .sphere: "Sphere"
        case .cube: "Cube"
        case .cylinder: "Cylinder"
        case .cone: "Cone"
        case .pyramid: "Pyramid"
        case .rectangularPrism: "Rectangular Prism"
        }
    }

    var icon: String {
        switch self {
        case .circle: "circle"
        case .rectangle: "rectangle"
        case .square: "square"
        case .triangle: "triangle"
        case .trapezoid: "trapezoid.and.line.vertical"
        case .parallelogram: "skew"
        case .ellipse: "oval"
        case .regularPolygon: "hexagon"
        case .sphere: "globe"
        case .cube: "cube"
        case .cylinder: "cylinder"
        case .cone: "cone"
        case .pyramid: "pyramid"
        case .rectangularPrism: "shippingbox"
        }
    }

    var inputFields: [ShapeInputField] {
        switch self {
        case .circle: [.radius]
        case .rectangle: [.length, .width]
        case .square: [.side]
        case .triangle: [.base, .height, .sideA, .sideB, .sideC]
        case .trapezoid: [.baseA, .baseB, .height, .sideA, .sideB]
        case .parallelogram: [.base, .height, .side]
        case .ellipse: [.semiMajor, .semiMinor]
        case .regularPolygon: [.side, .numberOfSides]
        case .sphere: [.radius]
        case .cube: [.side]
        case .cylinder: [.radius, .height]
        case .cone: [.radius, .height]
        case .pyramid: [.base, .height, .baseWidth]
        case .rectangularPrism: [.length, .width, .height]
        }
    }
}

// MARK: - Input Field

enum ShapeInputField: String, Identifiable {
    case radius = "Radius"
    case length = "Length"
    case width = "Width"
    case height = "Height"
    case side = "Side"
    case sideA = "Side A"
    case sideB = "Side B"
    case sideC = "Side C"
    case base = "Base"
    case baseA = "Base A (top)"
    case baseB = "Base B (bottom)"
    case baseWidth = "Base Width"
    case semiMajor = "Semi-Major Axis"
    case semiMinor = "Semi-Minor Axis"
    case numberOfSides = "Number of Sides"

    var id: String { rawValue }
}

// MARK: - Result

struct GeometryResult: Identifiable {
    let id = UUID()
    let label: String
    let value: Double
    let unit: String
    let formula: String
}
