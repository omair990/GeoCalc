import Foundation

enum CalculatorAction: Equatable {
    case digit(String)
    case decimal
    case op(Operator)
    case equals
    case clear
    case allClear
    case toggleSign
    case percent
    case backspace
    case leftParen
    case rightParen
    case memoryAdd
    case memorySubtract
    case memoryClear
    case memoryRecall
    case undo
    case redo
    // Scientific
    case scientific(ScientificFunction)
    case constant(MathConstant)
    case power
    case squareRoot
    case factorial
}

enum ScientificFunction: String, Equatable {
    case sin, cos, tan
    case asin, acos, atan
    case log, ln
    case sinh, cosh, tanh

    var symbol: String {
        switch self {
        case .sin: "sin("
        case .cos: "cos("
        case .tan: "tan("
        case .asin: "asin("
        case .acos: "acos("
        case .atan: "atan("
        case .log: "log("
        case .ln: "ln("
        case .sinh: "sinh("
        case .cosh: "cosh("
        case .tanh: "tanh("
        }
    }
}

enum MathConstant: String, Equatable {
    case pi
    case e

    var value: String {
        switch self {
        case .pi: "3.14159265358979"
        case .e: "2.71828182845905"
        }
    }

    var display: String {
        switch self {
        case .pi: "π"
        case .e: "e"
        }
    }
}
