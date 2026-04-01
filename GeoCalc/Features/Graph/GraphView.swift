import SwiftUI

struct GraphView: View {
    @State private var viewModel = GraphViewModel()
    @State private var dragOffset: CGSize = .zero
    @State private var lastDragOffset: CGSize = .zero
    @State private var currentScale: CGFloat = 1.0

    var body: some View {
        VStack(spacing: 16) {
            // Function picker
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(GraphFunction.allCases) { fn in
                        Button {
                            viewModel.selectFunction(fn)
                        } label: {
                            Text(fn.rawValue)
                                .font(.system(size: 14, weight: .medium, design: .monospaced))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(
                                    viewModel.selectedFunction == fn
                                    ? Color.orange
                                    : Color.gray.opacity(0.08)
                                )
                                .foregroundStyle(
                                    viewModel.selectedFunction == fn ? .white : .primary
                                )
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }

            // Graph canvas
            GraphCanvasView(
                points: viewModel.points,
                viewport: viewModel.viewport,
                showGrid: viewModel.showGrid,
                inspectedPoint: viewModel.inspectedPoint
            )
            .aspectRatio(1, contentMode: .fit)
            .gesture(
                MagnificationGesture()
                    .onChanged { scale in
                        currentScale = scale
                    }
                    .onEnded { scale in
                        let factor = 1.0 / scale
                        viewModel.zoom(by: factor)
                        currentScale = 1.0
                    }
            )
            .simultaneousGesture(
                DragGesture()
                    .onChanged { value in
                        dragOffset = value.translation
                    }
                    .onEnded { value in
                        let dx = -Double(value.translation.width) / 300 * viewModel.viewport.xRange
                        let dy = Double(value.translation.height) / 300 * viewModel.viewport.yRange
                        viewModel.pan(dx: dx, dy: dy)
                        dragOffset = .zero
                    }
            )
            .simultaneousGesture(
                LongPressGesture(minimumDuration: 0.3)
                    .sequenced(before: DragGesture(minimumDistance: 0))
                    .onEnded { value in
                        if case .second(true, let drag?) = value {
                            let x = viewModel.viewport.xMin +
                                Double(drag.location.x) / 300 * viewModel.viewport.xRange
                            viewModel.inspectAt(x: x)
                        }
                    }
            )
            .padding(.horizontal)

            // Inspected point display
            if let ip = viewModel.inspectedPoint {
                HStack {
                    Text("x: \(String(format: "%.2f", ip.x))")
                    Text("y: \(String(format: "%.2f", ip.y))")
                }
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .foregroundStyle(.secondary)
            }

            // Controls
            HStack(spacing: 20) {
                Button {
                    viewModel.zoom(by: 0.5)
                } label: {
                    Image(systemName: "plus.magnifyingglass")
                        .font(.title3)
                }

                Button {
                    viewModel.zoom(by: 2.0)
                } label: {
                    Image(systemName: "minus.magnifyingglass")
                        .font(.title3)
                }

                Button {
                    viewModel.showGrid.toggle()
                    viewModel.resample()
                } label: {
                    Image(systemName: viewModel.showGrid ? "grid" : "grid.circle")
                        .font(.title3)
                }

                Spacer()

                Button {
                    viewModel.resetViewport()
                    viewModel.clearInspection()
                } label: {
                    Text("Reset")
                        .font(.subheadline.weight(.medium))
                }
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding(.top)
        .navigationTitle("Graph")
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

#Preview {
    NavigationStack {
        GraphView()
    }
    .preferredColorScheme(.dark)
}
