import SwiftUI

struct GeometryCalcView: View {
    @State private var viewModel = GeometryViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Category picker
                Picker("Category", selection: $viewModel.selectedCategory) {
                    ForEach(ShapeCategory.allCases) { category in
                        Text(category.rawValue).tag(category)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .onChange(of: viewModel.selectedCategory) { _, newValue in
                    viewModel.selectCategory(newValue)
                }

                // Shape grid
                LazyVGrid(columns: [
                    GridItem(.adaptive(minimum: 90), spacing: 12)
                ], spacing: 12) {
                    ForEach(viewModel.shapesForCategory) { shape in
                        ShapeCardView(
                            shape: shape,
                            isSelected: viewModel.selectedShape == shape
                        ) {
                            viewModel.selectShape(shape)
                        }
                    }
                }
                .padding(.horizontal)

                Divider()

                // Input fields
                VStack(alignment: .leading, spacing: 14) {
                    Text("Dimensions")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(viewModel.selectedShape.inputFields) { field in
                        GeometryInputFieldView(
                            field: field,
                            value: Binding(
                                get: { viewModel.inputs[field] ?? "" },
                                set: { newValue in
                                    viewModel.inputs[field] = newValue
                                    viewModel.calculate()
                                }
                            )
                        )
                        .padding(.horizontal)
                    }
                }

                // Results
                if !viewModel.results.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Results")
                            .font(.headline)
                            .padding(.horizontal)

                        ForEach(viewModel.results) { result in
                            GeometryResultRowView(result: result)
                                .padding(.horizontal)
                        }
                    }
                }

                Spacer(minLength: 40)
            }
            .padding(.top)
        }
        .navigationTitle("Geometry")
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

// MARK: - Shape Card

struct ShapeCardView: View {
    let shape: GeometryShape
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 6) {
                Image(systemName: shape.icon)
                    .font(.title2)
                    .frame(height: 28)
                Text(shape.displayName)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                isSelected
                ? Color.orange.opacity(0.2)
                : Color.gray.opacity(0.08)
            )
            .foregroundStyle(isSelected ? .orange : .primary)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? Color.orange : Color.clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(shape.displayName)
    }
}

// MARK: - Input Field

struct GeometryInputFieldView: View {
    let field: ShapeInputField
    @Binding var value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(field.rawValue)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)

            TextField("Enter \(field.rawValue.lowercased())", text: $value)
                #if !os(macOS)
                .keyboardType(.decimalPad)
                #endif
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .padding(12)
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - Result Row

struct GeometryResultRowView: View {
    let result: GeometryResult

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(result.label)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)

                Spacer()

                Button {
                    ClipboardHelper.copy(formattedValue)
                } label: {
                    Image(systemName: "doc.on.doc")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Copy \(result.label)")
            }

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(formattedValue)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)

                Text(result.unit)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Text(result.formula)
                .font(.system(size: 12, weight: .regular, design: .monospaced))
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var formattedValue: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 6
        formatter.minimumFractionDigits = 0
        return formatter.string(from: NSNumber(value: result.value)) ?? String(format: "%.4f", result.value)
    }
}

#Preview {
    NavigationStack {
        GeometryCalcView()
    }
    .preferredColorScheme(.dark)
}
