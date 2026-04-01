import SwiftUI

enum ButtonCategory {
    case numeric
    case operatorBtn
    case utility
    case equals

    var backgroundColor: Color {
        switch self {
        case .numeric: CalcFlowColors.numericButton
        case .operatorBtn: CalcFlowColors.operatorButton
        case .utility: CalcFlowColors.utilityButton
        case .equals: CalcFlowColors.operatorButton
        }
    }

    var foregroundColor: Color {
        switch self {
        case .numeric: .white
        case .operatorBtn: .white
        case .utility: .white
        case .equals: .white
        }
    }
}

struct CalculatorButtonModel: Identifiable {
    let id = UUID()
    let title: String
    let action: CalculatorAction
    let category: ButtonCategory
    let span: Int

    init(_ title: String, action: CalculatorAction, category: ButtonCategory, span: Int = 1) {
        self.title = title
        self.action = action
        self.category = category
        self.span = span
    }
}

struct CalculatorButtonView: View {
    let model: CalculatorButtonModel
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text(model.title)
                .font(model.category == .utility ? CalcFlowTypography.keypadSmallFont : CalcFlowTypography.keypadFont)
                .fontWeight(.medium)
                .foregroundStyle(model.category.foregroundColor)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(model.category.backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: CalcFlowLayout.buttonCornerRadius))
                .scaleEffect(isPressed ? 0.92 : 1.0)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabelFor(model))
        .sensoryFeedback(.impact(flexibility: .soft), trigger: isPressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !isPressed { isPressed = true }
                }
                .onEnded { _ in
                    isPressed = false
                }
        )
    }

    private func accessibilityLabelFor(_ model: CalculatorButtonModel) -> String {
        switch model.action {
        case .op(.add): return "Plus"
        case .op(.subtract): return "Minus"
        case .op(.multiply): return "Multiply"
        case .op(.divide): return "Divide"
        case .equals: return "Equals"
        case .clear: return "Clear"
        case .allClear: return "All Clear"
        case .toggleSign: return "Toggle Sign"
        case .percent: return "Percent"
        case .decimal: return "Decimal Point"
        case .leftParen: return "Open Parenthesis"
        case .rightParen: return "Close Parenthesis"
        default: return model.title
        }
    }
}
