import SwiftUI

struct CalculatorView: View {
    @State private var viewModel: CalculatorViewModel
    @State private var showHistory = false
    @State private var showGraph = false
    @State private var showConverter = false
    @State private var showSettings = false
    @State private var showGeometry = false

    init(viewModel: CalculatorViewModel = CalculatorViewModel()) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Display
                Spacer(minLength: 8)
                DisplayView(
                    expression: viewModel.expression,
                    result: viewModel.displayResult,
                    errorMessage: viewModel.errorMessage,
                    hasMemory: viewModel.hasMemory
                )

                Spacer(minLength: 4)

                // Mode switcher + Undo/Redo row
                HStack(spacing: 12) {
                    // Mode toggle
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            viewModel.isScientificMode.toggle()
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: viewModel.isScientificMode ? "function" : "number")
                                .font(.system(size: 13, weight: .semibold))
                            Text(viewModel.isScientificMode ? "SCI" : "STD")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                        }
                        .foregroundStyle(viewModel.isScientificMode ? .orange : .secondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(
                            viewModel.isScientificMode
                            ? Color.orange.opacity(0.15)
                            : Color.gray.opacity(0.12)
                        )
                        .clipShape(Capsule())
                    }
                    .accessibilityLabel(viewModel.isScientificMode ? "Switch to Standard" : "Switch to Scientific")

                    Button { viewModel.perform(.undo) } label: {
                        Image(systemName: "arrow.uturn.backward")
                            .foregroundStyle(viewModel.canUndo ? Color.primary : Color.gray.opacity(0.4))
                    }
                    .disabled(!viewModel.canUndo)
                    .accessibilityLabel("Undo")

                    Button { viewModel.perform(.redo) } label: {
                        Image(systemName: "arrow.uturn.forward")
                            .foregroundStyle(viewModel.canRedo ? Color.primary : Color.gray.opacity(0.4))
                    }
                    .disabled(!viewModel.canRedo)
                    .accessibilityLabel("Redo")

                    Spacer()

                    // Memory buttons
                    Group {
                        Button("MC") { viewModel.perform(.memoryClear) }
                            .disabled(!viewModel.hasMemory)
                        Button("MR") { viewModel.perform(.memoryRecall) }
                            .disabled(!viewModel.hasMemory)
                        Button("M+") { viewModel.perform(.memoryAdd) }
                        Button("M−") { viewModel.perform(.memorySubtract) }
                    }
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
                }
                .padding(.horizontal, CalcFlowLayout.screenPadding)
                .padding(.vertical, 4)

                // Keypad (switches between standard and scientific)
                if viewModel.isScientificMode {
                    ScientificKeypadView { action in
                        viewModel.perform(action)
                    }
                    .padding(.horizontal, CalcFlowLayout.screenPadding - 4)
                    .padding(.bottom, 2)
                    .transition(.move(edge: .leading).combined(with: .opacity))
                } else {
                    KeypadView { action in
                        viewModel.perform(action)
                    }
                    .padding(.horizontal, CalcFlowLayout.screenPadding)
                    .padding(.bottom, 4)
                    .transition(.move(edge: .trailing).combined(with: .opacity))
                }

                // Bottom utility bar
                HStack(spacing: 20) {
                    Button {
                        showGraph = true
                    } label: {
                        Label("Graph", systemImage: "chart.xyaxis.line")
                            .font(.caption)
                    }

                    Button {
                        showConverter = true
                    } label: {
                        Label("Convert", systemImage: "arrow.left.arrow.right")
                            .font(.caption)
                    }

                    Button {
                        showGeometry = true
                    } label: {
                        Label("Geometry", systemImage: "triangle")
                            .font(.caption)
                    }

                    Spacer()

                    Button {
                        ClipboardHelper.copy(viewModel.displayResult)
                    } label: {
                        Label("Copy", systemImage: "doc.on.doc")
                            .font(.caption)
                    }
                    .accessibilityLabel("Copy Result")
                }
                .foregroundStyle(.secondary)
                .padding(.horizontal, CalcFlowLayout.screenPadding)
                .padding(.vertical, 8)
            }
            .background(.background)
            .toolbar {
                ToolbarItem(placement: .navigation) {
                    Button {
                        showHistory = true
                    } label: {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                    .accessibilityLabel("History")
                }
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                    .accessibilityLabel("Settings")
                }
            }
            .sheet(isPresented: $showHistory) {
                HistorySheetView(
                    historyStore: viewModel.historyStore,
                    onRestore: { record in
                        viewModel.expression = record.expression
                        showHistory = false
                    }
                )
            }
            .navigationDestination(isPresented: $showGraph) {
                GraphView()
            }
            .navigationDestination(isPresented: $showConverter) {
                ConverterView()
            }
            .navigationDestination(isPresented: $showGeometry) {
                GeometryCalcView()
            }
            .navigationDestination(isPresented: $showSettings) {
                SettingsView(settingsStore: viewModel.settingsStore)
            }
            .preferredColorScheme(viewModel.settingsStore.theme.colorScheme)
        }
    }
}

#Preview {
    CalculatorView()
        .preferredColorScheme(.dark)
}
