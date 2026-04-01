import Foundation

struct GraphSamplingService {
    static func sample(
        function: GraphFunction,
        viewport: GraphViewport,
        sampleCount: Int = 300
    ) -> [GraphPoint] {
        let step = viewport.xRange / Double(sampleCount)
        var points: [GraphPoint] = []
        points.reserveCapacity(sampleCount)

        for i in 0...sampleCount {
            let x = viewport.xMin + Double(i) * step
            if let y = function.evaluate(x), y.isFinite {
                points.append(GraphPoint(x: x, y: y))
            }
        }
        return points
    }
}
