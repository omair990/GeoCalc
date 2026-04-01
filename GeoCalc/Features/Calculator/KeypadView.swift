import SwiftUI

struct KeypadView: View {
    let onAction: (CalculatorAction) -> Void

    private let rows: [[CalculatorButtonModel]] = [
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
            CalculatorButtonModel("0", action: .digit("0"), category: .numeric, span: 1),
            CalculatorButtonModel(".", action: .decimal, category: .numeric),
            CalculatorButtonModel("(", action: .leftParen, category: .utility),
            CalculatorButtonModel(")", action: .rightParen, category: .utility),
        ],
    ]

    var body: some View {
        VStack(spacing: CalcFlowLayout.buttonSpacing) {
            ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                HStack(spacing: CalcFlowLayout.buttonSpacing) {
                    ForEach(row) { button in
                        CalculatorButtonView(model: button) {
                            onAction(button.action)
                        }
                        .frame(maxWidth: .infinity)
                        .aspectRatio(button.span > 1 ? CGFloat(button.span) : 1, contentMode: .fit)
                    }
                }
            }

            // Equals row
            HStack(spacing: CalcFlowLayout.buttonSpacing) {
                Button {
                    onAction(.backspace)
                } label: {
                    Image(systemName: "delete.left")
                        .font(.title2)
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
