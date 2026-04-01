import Foundation
import SwiftUI

@Observable
final class CalculatorViewModel {
    // MARK: - Display State
    var expression: String = ""
    var displayResult: String = "0"
    var errorMessage: String?
    var memoryValue: Decimal?
    var hasMemory: Bool { memoryValue != nil }
    var isScientificMode: Bool = false

    // MARK: - Undo/Redo
    private var undoStack: [String] = []
    private var redoStack: [String] = []
    var canUndo: Bool { !undoStack.isEmpty }
    var canRedo: Bool { !redoStack.isEmpty }

    // MARK: - Dependencies
    private let engine: CalculatorEngineProtocol
    private let formatter: NumberFormattingServiceProtocol
    let haptics: HapticService
    let historyStore: HistoryStore
    let settingsStore: SettingsStore

    // MARK: - Internal state
    private var justEvaluated = false

    init(
        engine: CalculatorEngineProtocol = CalculatorEngine(),
        formatter: NumberFormattingServiceProtocol = NumberFormattingService(),
        haptics: HapticService = HapticService(),
        historyStore: HistoryStore = HistoryStore(),
        settingsStore: SettingsStore = SettingsStore()
    ) {
        self.engine = engine
        self.formatter = formatter
        self.haptics = haptics
        self.historyStore = historyStore
        self.settingsStore = settingsStore
    }

    // MARK: - Actions

    func perform(_ action: CalculatorAction) {
        errorMessage = nil
        haptics.isEnabled = settingsStore.hapticsEnabled

        switch action {
        case .digit(let d):
            haptics.lightTap()
            if justEvaluated {
                pushUndo()
                expression = d
                justEvaluated = false
            } else {
                pushUndo()
                expression.append(d)
            }
            evaluateLive()

        case .decimal:
            haptics.lightTap()
            pushUndo()
            if !currentNumberHasDecimal() {
                if expression.isEmpty || justEvaluated {
                    expression = "0."
                    justEvaluated = false
                } else {
                    expression.append(".")
                }
            }
            evaluateLive()

        case .op(let op):
            haptics.mediumTap()
            pushUndo()
            justEvaluated = false
            if let last = expression.last, "+-×÷".contains(String(last)) {
                expression.removeLast()
            }
            if expression.isEmpty {
                expression = "0"
            }
            expression.append(op.symbol)
            redoStack.removeAll()

        case .equals:
            evaluate()

        case .clear:
            haptics.lightTap()
            pushUndo()
            if expression.isEmpty {
                displayResult = "0"
            } else {
                expression = ""
                displayResult = "0"
            }

        case .allClear:
            haptics.lightTap()
            pushUndo()
            expression = ""
            displayResult = "0"
            errorMessage = nil
            justEvaluated = false

        case .toggleSign:
            haptics.lightTap()
            pushUndo()
            toggleSign()
            evaluateLive()

        case .percent:
            haptics.lightTap()
            pushUndo()
            expression.append("%")
            evaluateLive()

        case .backspace:
            haptics.lightTap()
            pushUndo()
            if !expression.isEmpty {
                expression.removeLast()
                evaluateLive()
            }

        case .leftParen:
            haptics.lightTap()
            pushUndo()
            if justEvaluated { expression = ""; justEvaluated = false }
            expression.append("(")

        case .rightParen:
            haptics.lightTap()
            pushUndo()
            expression.append(")")
            evaluateLive()

        case .memoryAdd:
            haptics.mediumTap()
            if let current = currentDecimalResult() {
                memoryValue = (memoryValue ?? 0) + current
            }

        case .memorySubtract:
            haptics.mediumTap()
            if let current = currentDecimalResult() {
                memoryValue = (memoryValue ?? 0) - current
            }

        case .memoryClear:
            haptics.lightTap()
            memoryValue = nil

        case .memoryRecall:
            haptics.lightTap()
            if let mem = memoryValue {
                pushUndo()
                expression.append("\(mem)")
                evaluateLive()
            }

        case .undo:
            haptics.lightTap()
            performUndo()

        case .redo:
            haptics.lightTap()
            performRedo()

        // Scientific
        case .scientific(let fn):
            haptics.mediumTap()
            pushUndo()
            if justEvaluated { justEvaluated = false }
            expression.append(fn.symbol)

        case .constant(let c):
            haptics.lightTap()
            pushUndo()
            if justEvaluated {
                expression = c.value
                justEvaluated = false
            } else {
                expression.append(c.value)
            }
            evaluateLive()

        case .power:
            haptics.mediumTap()
            pushUndo()
            justEvaluated = false
            expression.append("^")

        case .squareRoot:
            haptics.mediumTap()
            pushUndo()
            if justEvaluated { justEvaluated = false }
            expression.append("sqrt(")

        case .factorial:
            haptics.lightTap()
            pushUndo()
            expression.append("!")
            evaluateLive()
        }
    }

    // MARK: - Evaluation

    private func evaluate() {
        guard !expression.isEmpty else { return }

        let result = engine.evaluate(expression: expression)
        switch result {
        case .success(let value):
            haptics.successFeedback()
            let formatted = formatter.format(
                value,
                precision: settingsStore.precision,
                grouping: settingsStore.groupingEnabled
            )
            let record = CalculationRecord(
                expression: expression,
                result: formatted
            )
            historyStore.add(record)
            displayResult = formatted
            expression = formatted.replacingOccurrences(of: ",", with: "")
                .replacingOccurrences(of: " ", with: "")
            justEvaluated = true
            undoStack.removeAll()
            redoStack.removeAll()

        case .failure(let error):
            haptics.warningFeedback()
            errorMessage = error.localizedDescription
        }
    }

    private func evaluateLive() {
        guard !expression.isEmpty else {
            displayResult = "0"
            return
        }
        let result = engine.evaluate(expression: expression)
        switch result {
        case .success(let value):
            displayResult = formatter.format(
                value,
                precision: settingsStore.precision,
                grouping: settingsStore.groupingEnabled
            )
        case .failure:
            break
        }
    }

    private func currentDecimalResult() -> Decimal? {
        let result = engine.evaluate(expression: expression)
        if case .success(let value) = result { return value }
        return nil
    }

    // MARK: - Undo / Redo

    private func pushUndo() {
        undoStack.append(expression)
        redoStack.removeAll()
    }

    private func performUndo() {
        guard let previous = undoStack.popLast() else { return }
        redoStack.append(expression)
        expression = previous
        evaluateLive()
    }

    private func performRedo() {
        guard let next = redoStack.popLast() else { return }
        undoStack.append(expression)
        expression = next
        evaluateLive()
    }

    // MARK: - Helpers

    private func toggleSign() {
        if expression.hasPrefix("−") || expression.hasPrefix("-") {
            expression.removeFirst()
        } else if !expression.isEmpty {
            expression = "−" + expression
        }
    }

    private func currentNumberHasDecimal() -> Bool {
        let operators = CharacterSet(charactersIn: "+-×÷(")
        if let lastOpRange = expression.rangeOfCharacter(from: operators, options: .backwards) {
            let currentNum = String(expression[lastOpRange.upperBound...])
            return currentNum.contains(".")
        }
        return expression.contains(".")
    }
}
