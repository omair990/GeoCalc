import SwiftUI

struct GraphCanvasView: View {
    let points: [GraphPoint]
    let viewport: GraphViewport
    let showGrid: Bool
    let inspectedPoint: GraphPoint?

    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            // Coordinate transforms
            func toScreen(_ x: Double, _ y: Double) -> CGPoint {
                let sx = (x - viewport.xMin) / viewport.xRange * w
                let sy = (1 - (y - viewport.yMin) / viewport.yRange) * h
                return CGPoint(x: sx, y: sy)
            }

            // Draw grid
            if showGrid {
                let gridColor = Color.gray.opacity(0.2)
                let gridSpacing = calculateGridSpacing(range: viewport.xRange)

                // Vertical grid lines
                var gx = (viewport.xMin / gridSpacing).rounded(.down) * gridSpacing
                while gx <= viewport.xMax {
                    let p1 = toScreen(gx, viewport.yMin)
                    let p2 = toScreen(gx, viewport.yMax)
                    var path = Path()
                    path.move(to: p1)
                    path.addLine(to: p2)
                    context.stroke(path, with: .color(gridColor), lineWidth: 0.5)
                    gx += gridSpacing
                }

                // Horizontal grid lines
                var gy = (viewport.yMin / gridSpacing).rounded(.down) * gridSpacing
                while gy <= viewport.yMax {
                    let p1 = toScreen(viewport.xMin, gy)
                    let p2 = toScreen(viewport.xMax, gy)
                    var path = Path()
                    path.move(to: p1)
                    path.addLine(to: p2)
                    context.stroke(path, with: .color(gridColor), lineWidth: 0.5)
                    gy += gridSpacing
                }
            }

            // Draw axes
            let axisColor = Color.gray.opacity(0.6)
            if viewport.yMin <= 0 && viewport.yMax >= 0 {
                let p1 = toScreen(viewport.xMin, 0)
                let p2 = toScreen(viewport.xMax, 0)
                var path = Path()
                path.move(to: p1)
                path.addLine(to: p2)
                context.stroke(path, with: .color(axisColor), lineWidth: 1)
            }
            if viewport.xMin <= 0 && viewport.xMax >= 0 {
                let p1 = toScreen(0, viewport.yMin)
                let p2 = toScreen(0, viewport.yMax)
                var path = Path()
                path.move(to: p1)
                path.addLine(to: p2)
                context.stroke(path, with: .color(axisColor), lineWidth: 1)
            }

            // Draw function curve
            if points.count > 1 {
                var curvePath = Path()
                let first = toScreen(points[0].x, points[0].y)
                curvePath.move(to: first)

                for i in 1..<points.count {
                    let pt = toScreen(points[i].x, points[i].y)
                    // Skip huge jumps (discontinuities)
                    let prev = toScreen(points[i-1].x, points[i-1].y)
                    if abs(pt.y - prev.y) > h * 2 {
                        curvePath.move(to: pt)
                    } else {
                        curvePath.addLine(to: pt)
                    }
                }

                context.stroke(curvePath, with: .color(.orange), lineWidth: 2.5)
            }

            // Draw inspected point
            if let ip = inspectedPoint {
                let screenPt = toScreen(ip.x, ip.y)
                let dotSize: CGFloat = 10
                let dotRect = CGRect(
                    x: screenPt.x - dotSize/2,
                    y: screenPt.y - dotSize/2,
                    width: dotSize,
                    height: dotSize
                )
                context.fill(Path(ellipseIn: dotRect), with: .color(.orange))
            }
        }
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func calculateGridSpacing(range: Double) -> Double {
        let rough = range / 10
        let magnitude = pow(10, floor(log10(rough)))
        let normalized = rough / magnitude
        if normalized < 2 { return magnitude }
        if normalized < 5 { return 2 * magnitude }
        return 5 * magnitude
    }
}
