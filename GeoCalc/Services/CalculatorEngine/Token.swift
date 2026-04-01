import Foundation

enum Token: Equatable {
    case number(String)
    case op(Operator)
    case leftParen
    case rightParen
    case function(MathFunction)
    case percent
}

enum Operator: String, Equatable {
    case add = "+"
    case subtract = "−"
    case multiply = "×"
    case divide = "÷"
    case power = "^"

    var precedence: Int {
        switch self {
        case .add, .subtract: 1
        case .multiply, .divide: 2
        case .power: 3
        }
    }

    var isLeftAssociative: Bool {
        switch self {
        case .power: false
        default: true
        }
    }

    var symbol: String { rawValue }

    func apply(_ lhs: Decimal, _ rhs: Decimal) throws -> Decimal {
        switch self {
        case .add: return lhs + rhs
        case .subtract: return lhs - rhs
        case .multiply: return lhs * rhs
        case .divide:
            guard rhs != 0 else { throw CalcError.divisionByZero }
            return lhs / rhs
        case .power:
            let result = pow(lhs.doubleValue, rhs.doubleValue)
            guard result.isFinite else { throw CalcError.valueTooLarge }
            return Decimal(result)
        }
    }
}

enum MathFunction: String, Equatable, CaseIterable {
    case sin, cos, tan
    case asin, acos, atan
    case sinh, cosh, tanh
    case sqrt, log, ln
    case abs
    case factorial

    func apply(_ value: Decimal) throws -> Decimal {
        let d = value.doubleValue
        let result: Double
        switch self {
        case .sin: result = Foundation.sin(d)
        case .cos: result = Foundation.cos(d)
        case .tan: result = Foundation.tan(d)
        case .asin:
            guard d >= -1 && d <= 1 else { throw CalcError.invalidExpression }
            result = Foundation.asin(d)
        case .acos:
            guard d >= -1 && d <= 1 else { throw CalcError.invalidExpression }
            result = Foundation.acos(d)
        case .atan: result = Foundation.atan(d)
        case .sinh: result = Foundation.sinh(d)
        case .cosh: result = Foundation.cosh(d)
        case .tanh: result = Foundation.tanh(d)
        case .sqrt:
            guard d >= 0 else { throw CalcError.invalidExpression }
            result = Foundation.sqrt(d)
        case .log:
            guard d > 0 else { throw CalcError.invalidExpression }
            result = Foundation.log10(d)
        case .ln:
            guard d > 0 else { throw CalcError.invalidExpression }
            result = Foundation.log(d)
        case .abs:
            result = Foundation.fabs(d)
        case .factorial:
            guard d >= 0, d == d.rounded(), d <= 170 else { throw CalcError.invalidExpression }
            result = factorialValue(Int(d))
        }
        guard result.isFinite else { throw CalcError.valueTooLarge }
        return Decimal(result)
    }

    private func factorialValue(_ n: Int) -> Double {
        guard n > 1 else { return 1 }
        var result: Double = 1
        for i in 2...n {
            result *= Double(i)
        }
        return result
    }
}

enum CalcError: Error, LocalizedError {
    case invalidExpression
    case divisionByZero
    case valueTooLarge
    case mismatchedParentheses

    var errorDescription: String? {
        switch self {
        case .invalidExpression: "Invalid expression"
        case .divisionByZero: "Cannot divide by zero"
        case .valueTooLarge: "Value too large"
        case .mismatchedParentheses: "Mismatched parentheses"
        }
    }
}
