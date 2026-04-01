import Foundation

@Observable
final class GraphViewModel {
    var selectedFunction: GraphFunction = .quadratic
    var viewport: GraphViewport = .default
    var points: [GraphPoint] = []
    var showGrid: Bool = true
    var inspectedPoint: GraphPoint?

    init() {
        resample()
    }

    func selectFunction(_ fn: GraphFunction) {
        selectedFunction = fn
        resample()
    }

    func zoom(by factor: Double) {
        viewport.zoom(by: factor)
        resample()
    }

    func pan(dx: Double, dy: Double) {
        viewport.pan(dx: dx, dy: dy)
        resample()
    }

    func resetViewport() {
        viewport = .default
        resample()
    }

    func resample() {
        points = GraphSamplingService.sample(
            function: selectedFunction,
            viewport: viewport
        )
    }

    func inspectAt(x: Double) {
        if let y = selectedFunction.evaluate(x), y.isFinite {
            inspectedPoint = GraphPoint(x: x, y: y)
        } else {
            inspectedPoint = nil
        }
    }

    func clearInspection() {
        inspectedPoint = nil
    }
}
