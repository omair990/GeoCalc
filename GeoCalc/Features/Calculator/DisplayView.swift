import SwiftUI

struct DisplayView: View {
    let expression: String
    let result: String
    let errorMessage: String?
    let hasMemory: Bool

    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            if hasMemory {
                HStack {
                    Text("M")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.orange)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(.orange.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    Spacer()
                }
            }

            // Expression line
            Text(expression.isEmpty ? " " : expression)
                .font(CalcFlowTypography.expressionFont)
                .foregroundStyle(.secondary)
                .lineLimit(2)
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .accessibilityLabel("Expression: \(expression.isEmpty ? "empty" : expression)")

            // Result line
            Text(result)
                .font(CalcFlowTypography.resultFont)
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.3)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .contentTransition(.numericText())
                .accessibilityLabel("Result: \(result)")

            // Error message
            if let error = errorMessage {
                Text(error)
                    .font(CalcFlowTypography.captionFont)
                    .foregroundStyle(CalcFlowColors.error)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .accessibilityLabel("Error: \(error)")
            }
        }
        .padding(.horizontal, CalcFlowLayout.displayPadding)
        .padding(.vertical, 12)
    }
}

#Preview {
    DisplayView(
        expression: "12 + 34 × 56",
        result: "1,916",
        errorMessage: nil,
        hasMemory: true
    )
    .preferredColorScheme(.dark)
}
