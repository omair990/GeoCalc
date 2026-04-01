import SwiftUI

struct ScientificKeypadView: View {
    let onAction: (CalculatorAction) -> Void

    private let scientificRows: [[CalculatorButtonModel]] = [
        [
            CalculatorButtonModel("sin", action: .scientific(.sin), category: .utility),
            CalculatorButtonModel("cos", action: .scientific(.cos), category: .utility),
            CalculatorButtonModel("tan", action: .scientific(.tan), category: .utility),
            CalculatorButtonModel("π", action: .constant(.pi), category: .utility),
        ],
        [
            CalculatorButtonModel("asin", action: .scientific(.asin), category: .utility),
            CalculatorButtonModel("acos", action: .scientific(.acos), category: .utility),
            CalculatorButtonModel("atan", action: .scientific(.atan), category: .utility),
            CalculatorButtonModel("e", action: .constant(.e), category: .utility),
        ],
        [
            CalculatorButtonModel("ln", action: .scientific(.ln), category: .utility),
            CalculatorButtonModel("log", action: .scientific(.log), category: .utility),
            CalculatorButtonModel("√", action: .squareRoot, category: .utility),
            CalculatorButtonModel("x^y", action: .power, category: .utility),
        ],
        [
            CalculatorButtonModel("sinh", action: .scientific(.sinh), category: .utility),
            CalculatorButtonModel("cosh", action: .scientific(.cosh), category: .utility),
            CalculatorButtonModel("tanh", action: .scientific(.tanh), category: .utility),
            CalculatorButtonModel("x!", action: .factorial, category: .utility),
        ],
    ]

    private let standardRows: [[CalculatorButtonModel]] = [
        [
            CalculatorButtonModel("AC", action: .allClear, category: .utility),
            CalculatorButtonModel("±", action: .toggleSign, category: .utility),
            CalculatorButtonModel("%", action: .percent, category: .utility),
            CalculatorButtonModel("÷", action: .op(.divide), category: .operatorBtn),
        ],
        [
            CalculatorButtonModel("7", action: .digit("7"), category: .numeric),
            CalculatorButtonModel("8", action: .digit("8"), category: .numeric),
            CalculatorButtonModel("9", action: .digit("9"), category: .numeric),
            CalculatorButtonModel("×", action: .op(.multiply), category: .operatorBtn),
        ],
        [
            CalculatorButtonModel("4", action: .digit("4"), category: .numeric),
            CalculatorButtonModel("5", action: .digit("5"), category: .numeric),
            CalculatorButtonModel("6", action: .digit("6"), category: .numeric),
            CalculatorButtonModel("−", action: .op(.subtract), category: .operatorBtn),
        ],
        [
            CalculatorButtonModel("1", action: .digit("1"), category: .numeric),
            CalculatorButtonModel("2", action: .digit("2"), category: .numeric),
            CalculatorButtonModel("3", action: .digit("3"), category: .numeric),
            CalculatorButtonModel("+", action: .op(.add), category: .operatorBtn),
        ],
        [
            CalculatorButtonModel("0", action: .digit("0"), category: .numeric),
            CalculatorButtonModel(".", action: .decimal, category: .numeric),
            CalculatorButtonModel("(", action: .leftParen, category: .utility),
            CalculatorButtonModel(")", action: .rightParen, category: .utility),
        ],
    ]

    var body: some View {
        VStack(spacing: CalcFlowLayout.buttonSpacing - 4) {
            // Scientific functions
            ForEach(Array(scientificRows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: CalcFlowLayout.buttonSpacing - 4) {
                    ForEach(row) { button in
                        CalculatorButtonView(model: button) {
                            onAction(button.action)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }

            Divider()
                .padding(.vertical, 2)

            // Standard keys
            ForEach(Array(standardRows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: CalcFlowLayout.buttonSpacing - 4) {
                    ForEach(row) { button in
                        CalculatorButtonView(model: button) {
                            onAction(button.action)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }

            // Equals + backspace row
            HStack(spacing: CalcFlowLayout.buttonSpacing - 4) {
                Button {
                    onAction(.backspace)
                } label: {
                    Image(systemName: "delete.left")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(CalcFlowColors.utilityButton)
                        .clipShape(RoundedRectangle(cornerRadius: CalcFlowLayout.buttonCornerRadius))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Backspace")

                CalculatorButtonView(
                    model: CalculatorButtonModel("=", action: .equals, category: .equals)
                ) {
                    onAction(.equals)
                }
                .frame(maxWidth: .infinity)
            }
            .frame(maxHeight: .infinity)
        }
    }
}

#Preview {
    ScientificKeypadView { _ in }
        .padding()
        .preferredColorScheme(.dark)
}
