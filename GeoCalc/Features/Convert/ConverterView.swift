import SwiftUI

struct ConverterView: View {
    @State private var viewModel = ConverterViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Category picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(ConversionCategory.allCases) { category in
                            Button {
                                viewModel.selectCategory(category)
                            } label: {
                                VStack(spacing: 6) {
                                    Image(systemName: category.icon)
                                        .font(.title3)
                                    Text(category.displayName)
                                        .font(.caption.weight(.medium))
                                }
                                .frame(width: 72, height: 64)
                                .background(
                                    viewModel.selectedCategory == category
                                    ? Color.orange.opacity(0.2)
                                    : Color.gray.opacity(0.08)
                                )
                                .foregroundStyle(
                                    viewModel.selectedCategory == category ? .orange : .primary
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            viewModel.selectedCategory == category ? Color.orange : Color.clear,
                                            lineWidth: 1.5
                                        )
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }

                // Input field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Value")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)

                    TextField("Enter value", text: $viewModel.inputValue)
                        #if !os(macOS)
                        .keyboardType(.decimalPad)
                        #endif
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .padding()
                        .background(Color.gray.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .onChange(of: viewModel.inputValue) {
                            viewModel.convert()
                        }
                }
                .padding(.horizontal)

                // Source unit picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("From")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)

                    Picker("Source Unit", selection: $viewModel.sourceUnit) {
                        ForEach(viewModel.availableUnits) { unit in
                            Text("\(unit.displayName) (\(unit.abbreviation))").tag(unit)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .onChange(of: viewModel.sourceUnit) {
                        viewModel.convert()
                    }
                }
                .padding(.horizontal)

                // Swap button
                Button {
                    viewModel.swap()
                } label: {
                    Image(systemName: "arrow.up.arrow.down")
                        .font(.title3.weight(.medium))
                        .foregroundStyle(.orange)
                        .frame(width: 44, height: 44)
                        .background(Color.orange.opacity(0.15))
                        .clipShape(Circle())
                }
                .accessibilityLabel("Swap Units")

                // Target unit picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("To")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)

                    Picker("Target Unit", selection: $viewModel.targetUnit) {
                        ForEach(viewModel.availableUnits) { unit in
                            Text("\(unit.displayName) (\(unit.abbreviation))").tag(unit)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .onChange(of: viewModel.targetUnit) {
                        viewModel.convert()
                    }
                }
                .padding(.horizontal)

                // Result card
                if !viewModel.result.isEmpty {
                    VStack(spacing: 8) {
                        Text(viewModel.result)
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundStyle(.primary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)

                        Text(viewModel.targetUnit.displayName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                    .background(Color.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal)
                }
            }
            .padding(.top)
        }
        .navigationTitle("Convert")
        #if !os(macOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

#Preview {
    NavigationStack {
        ConverterView()
    }
    .preferredColorScheme(.dark)
}
