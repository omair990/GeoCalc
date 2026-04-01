import SwiftUI

struct HistorySheetView: View {
    @Bindable var historyStore: HistoryStore
    let onRestore: (CalculationRecord) -> Void
    @State private var showClearConfirmation = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Group {
                if historyStore.records.isEmpty {
                    ContentUnavailableView(
                        "No History",
                        systemImage: "clock",
                        description: Text("Your calculations will appear here.")
                    )
                } else {
                    List {
                        // Pinned section
                        let pinned = historyStore.records.filter(\.isPinned)
                        if !pinned.isEmpty {
                            Section("Pinned") {
                                ForEach(pinned) { record in
                                    HistoryRowView(record: record) {
                                        onRestore(record)
                                    }
                                    .swipeActions(edge: .trailing) {
                                        Button(role: .destructive) {
                                            historyStore.deleteRecord(record)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                    .swipeActions(edge: .leading) {
                                        Button {
                                            historyStore.togglePin(record)
                                        } label: {
                                            Label("Unpin", systemImage: "pin.slash")
                                        }
                                        .tint(.orange)
                                    }
                                    .contextMenu {
                                        Button {
                                            ClipboardHelper.copy(record.result)
                                        } label: {
                                            Label("Copy Result", systemImage: "doc.on.doc")
                                        }
                                    }
                                }
                            }
                        }

                        // Recent section
                        let recent = historyStore.records.filter { !$0.isPinned }
                        if !recent.isEmpty {
                            Section("Recent") {
                                ForEach(recent) { record in
                                    HistoryRowView(record: record) {
                                        onRestore(record)
                                    }
                                    .swipeActions(edge: .trailing) {
                                        Button(role: .destructive) {
                                            historyStore.deleteRecord(record)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                    .swipeActions(edge: .leading) {
                                        Button {
                                            historyStore.togglePin(record)
                                        } label: {
                                            Label("Pin", systemImage: "pin")
                                        }
                                        .tint(.orange)
                                    }
                                    .contextMenu {
                                        Button {
                                            ClipboardHelper.copy(record.result)
                                        } label: {
                                            Label("Copy Result", systemImage: "doc.on.doc")
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("History")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    if !historyStore.records.isEmpty {
                        Button("Clear All", role: .destructive) {
                            showClearConfirmation = true
                        }
                        .foregroundStyle(.red)
                    }
                }
            }
            .confirmationDialog(
                "Clear all history?",
                isPresented: $showClearConfirmation,
                titleVisibility: .visible
            ) {
                Button("Clear All", role: .destructive) {
                    historyStore.clearAll()
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }
}

struct HistoryRowView: View {
    let record: CalculationRecord
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 4) {
                Text(record.expression)
                    .font(CalcFlowTypography.historyExpressionFont)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text(record.result)
                    .font(CalcFlowTypography.historyResultFont)
                    .foregroundStyle(.primary)

                Text(record.timestamp, style: .relative)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(record.expression) equals \(record.result)")
    }
}
