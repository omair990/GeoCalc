import Foundation

struct GeometryCalculator {
    static func calculate(shape: GeometryShape, inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        switch shape {
        case .circle:
            return circleResults(inputs)
        case .rectangle:
            return rectangleResults(inputs)
        case .square:
            return squareResults(inputs)
        case .triangle:
            return triangleResults(inputs)
        case .trapezoid:
            return trapezoidResults(inputs)
        case .parallelogram:
            return parallelogramResults(inputs)
        case .ellipse:
            return ellipseResults(inputs)
        case .regularPolygon:
            return regularPolygonResults(inputs)
        case .sphere:
            return sphereResults(inputs)
        case .cube:
            return cubeResults(inputs)
        case .cylinder:
            return cylinderResults(inputs)
        case .cone:
            return coneResults(inputs)
        case .pyramid:
            return pyramidResults(inputs)
        case .rectangularPrism:
            return rectangularPrismResults(inputs)
        }
    }

    // MARK: - 2D Shapes

    private static func circleResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let r = inputs[.radius], r > 0 else { return [] }
        return [
            GeometryResult(label: "Area", value: .pi * r * r, unit: "sq units", formula: "π × r²"),
            GeometryResult(label: "Circumference", value: 2 * .pi * r, unit: "units", formula: "2 × π × r"),
            GeometryResult(label: "Diameter", value: 2 * r, unit: "units", formula: "2 × r"),
        ]
    }

    private static func rectangleResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let l = inputs[.length], let w = inputs[.width], l > 0, w > 0 else { return [] }
        let diagonal = sqrt(l * l + w * w)
        return [
            GeometryResult(label: "Area", value: l * w, unit: "sq units", formula: "l × w"),
            GeometryResult(label: "Perimeter", value: 2 * (l + w), unit: "units", formula: "2 × (l + w)"),
            GeometryResult(label: "Diagonal", value: diagonal, unit: "units", formula: "√(l² + w²)"),
        ]
    }

    private static func squareResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let s = inputs[.side], s > 0 else { return [] }
        return [
            GeometryResult(label: "Area", value: s * s, unit: "sq units", formula: "s²"),
            GeometryResult(label: "Perimeter", value: 4 * s, unit: "units", formula: "4 × s"),
            GeometryResult(label: "Diagonal", value: s * sqrt(2), unit: "units", formula: "s × √2"),
        ]
    }

    private static func triangleResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        var results: [GeometryResult] = []

        if let b = inputs[.base], let h = inputs[.height], b > 0, h > 0 {
            results.append(GeometryResult(label: "Area", value: 0.5 * b * h, unit: "sq units", formula: "½ × b × h"))
        }

        let a = inputs[.sideA]
        let b2 = inputs[.sideB]
        let c = inputs[.sideC]
        if let a, let b2, let c, a > 0, b2 > 0, c > 0 {
            let perimeter = a + b2 + c
            results.append(GeometryResult(label: "Perimeter", value: perimeter, unit: "units", formula: "a + b + c"))

            // Heron's formula
            let s = perimeter / 2
            let heronArea = sqrt(s * (s - a) * (s - b2) * (s - c))
            if heronArea.isFinite && heronArea > 0 {
                results.append(GeometryResult(label: "Area (Heron)", value: heronArea, unit: "sq units", formula: "√[s(s-a)(s-b)(s-c)]"))
            }
        }

        return results
    }

    private static func trapezoidResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        var results: [GeometryResult] = []
        if let a = inputs[.baseA], let b = inputs[.baseB], let h = inputs[.height], a > 0, b > 0, h > 0 {
            results.append(GeometryResult(label: "Area", value: 0.5 * (a + b) * h, unit: "sq units", formula: "½ × (a + b) × h"))
        }
        if let a = inputs[.baseA], let b = inputs[.baseB],
           let s1 = inputs[.sideA], let s2 = inputs[.sideB],
           a > 0, b > 0, s1 > 0, s2 > 0 {
            results.append(GeometryResult(label: "Perimeter", value: a + b + s1 + s2, unit: "units", formula: "a + b + c + d"))
        }
        return results
    }

    private static func parallelogramResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let b = inputs[.base], let h = inputs[.height], b > 0, h > 0 else { return [] }
        var results = [
            GeometryResult(label: "Area", value: b * h, unit: "sq units", formula: "b × h"),
        ]
        if let s = inputs[.side], s > 0 {
            results.append(GeometryResult(label: "Perimeter", value: 2 * (b + s), unit: "units", formula: "2 × (b + s)"))
        }
        return results
    }

    private static func ellipseResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let a = inputs[.semiMajor], let b = inputs[.semiMinor], a > 0, b > 0 else { return [] }
        let approxPerimeter = .pi * (3 * (a + b) - sqrt((3 * a + b) * (a + 3 * b)))
        return [
            GeometryResult(label: "Area", value: .pi * a * b, unit: "sq units", formula: "π × a × b"),
            GeometryResult(label: "Perimeter (approx)", value: approxPerimeter, unit: "units", formula: "Ramanujan approx"),
        ]
    }

    private static func regularPolygonResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let s = inputs[.side], let n = inputs[.numberOfSides], s > 0, n >= 3 else { return [] }
        let perimeter = n * s
        let area = (n * s * s) / (4 * tan(.pi / n))
        let apothem = s / (2 * tan(.pi / n))
        return [
            GeometryResult(label: "Area", value: area, unit: "sq units", formula: "(n × s²) / (4 × tan(π/n))"),
            GeometryResult(label: "Perimeter", value: perimeter, unit: "units", formula: "n × s"),
            GeometryResult(label: "Apothem", value: apothem, unit: "units", formula: "s / (2 × tan(π/n))"),
            GeometryResult(label: "Interior Angle", value: (n - 2) * 180 / n, unit: "°", formula: "(n-2) × 180° / n"),
        ]
    }

    // MARK: - 3D Shapes

    private static func sphereResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let r = inputs[.radius], r > 0 else { return [] }
        return [
            GeometryResult(label: "Volume", value: (4.0/3.0) * .pi * r * r * r, unit: "cu units", formula: "⁴⁄₃ × π × r³"),
            GeometryResult(label: "Surface Area", value: 4 * .pi * r * r, unit: "sq units", formula: "4 × π × r²"),
            GeometryResult(label: "Diameter", value: 2 * r, unit: "units", formula: "2 × r"),
        ]
    }

    private static func cubeResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let s = inputs[.side], s > 0 else { return [] }
        return [
            GeometryResult(label: "Volume", value: s * s * s, unit: "cu units", formula: "s³"),
            GeometryResult(label: "Surface Area", value: 6 * s * s, unit: "sq units", formula: "6 × s²"),
            GeometryResult(label: "Space Diagonal", value: s * sqrt(3), unit: "units", formula: "s × √3"),
        ]
    }

    private static func cylinderResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let r = inputs[.radius], let h = inputs[.height], r > 0, h > 0 else { return [] }
        return [
            GeometryResult(label: "Volume", value: .pi * r * r * h, unit: "cu units", formula: "π × r² × h"),
            GeometryResult(label: "Lateral Area", value: 2 * .pi * r * h, unit: "sq units", formula: "2 × π × r × h"),
            GeometryResult(label: "Total Surface Area", value: 2 * .pi * r * (r + h), unit: "sq units", formula: "2 × π × r × (r + h)"),
        ]
    }

    private static func coneResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let r = inputs[.radius], let h = inputs[.height], r > 0, h > 0 else { return [] }
        let slant = sqrt(r * r + h * h)
        return [
            GeometryResult(label: "Volume", value: (1.0/3.0) * .pi * r * r * h, unit: "cu units", formula: "⅓ × π × r² × h"),
            GeometryResult(label: "Lateral Area", value: .pi * r * slant, unit: "sq units", formula: "π × r × l"),
            GeometryResult(label: "Total Surface Area", value: .pi * r * (r + slant), unit: "sq units", formula: "π × r × (r + l)"),
            GeometryResult(label: "Slant Height", value: slant, unit: "units", formula: "√(r² + h²)"),
        ]
    }

    private static func pyramidResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let b = inputs[.base], let h = inputs[.height], b > 0, h > 0 else { return [] }
        var results: [GeometryResult] = []
        // Square base pyramid
        let baseArea = b * b
        results.append(GeometryResult(label: "Volume", value: (1.0/3.0) * baseArea * h, unit: "cu units", formula: "⅓ × b² × h"))
        results.append(GeometryResult(label: "Base Area", value: baseArea, unit: "sq units", formula: "b²"))

        let slantHeight = sqrt(h * h + (b / 2) * (b / 2))
        results.append(GeometryResult(label: "Slant Height", value: slantHeight, unit: "units", formula: "√(h² + (b/2)²)"))
        results.append(GeometryResult(label: "Lateral Area", value: 2 * b * slantHeight, unit: "sq units", formula: "2 × b × slant"))
        results.append(GeometryResult(label: "Total Surface Area", value: baseArea + 2 * b * slantHeight, unit: "sq units", formula: "b² + 2bl"))
        return results
    }

    private static func rectangularPrismResults(_ inputs: [ShapeInputField: Double]) -> [GeometryResult] {
        guard let l = inputs[.length], let w = inputs[.width], let h = inputs[.height],
              l > 0, w > 0, h > 0 else { return [] }
        return [
            GeometryResult(label: "Volume", value: l * w * h, unit: "cu units", formula: "l × w × h"),
            GeometryResult(label: "Surface Area", value: 2 * (l*w + l*h + w*h), unit: "sq units", formula: "2(lw + lh + wh)"),
            GeometryResult(label: "Space Diagonal", value: sqrt(l*l + w*w + h*h), unit: "units", formula: "√(l² + w² + h²)"),
        ]
    }
}
