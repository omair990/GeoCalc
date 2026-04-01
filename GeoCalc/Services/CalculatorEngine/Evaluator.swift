import Foundation

// Shunting-yard based evaluator
struct Evaluator {
    static func evaluate(_ tokens: [Token]) throws -> Decimal {
        var outputQueue: [Token] = []
        var operatorStack: [Token] = []

        for token in tokens {
            switch token {
            case .number:
                outputQueue.append(token)

            case .percent:
                // Apply percent to the last number in the output queue
                guard let last = outputQueue.last, case .number(let numStr) = last else {
                    throw CalcError.invalidExpression
                }
                guard let value = Decimal(string: numStr) else {
                    throw CalcError.invalidExpression
                }
                outputQueue.removeLast()
                let percentValue = value / 100
                outputQueue.append(.number("\(percentValue)"))

            case .function:
                operatorStack.append(token)

            case .op(let op):
                while let top = operatorStack.last {
                    if case .op(let topOp) = top {
                        if (op.isLeftAssociative && op.precedence <= topOp.precedence) ||
                            (!op.isLeftAssociative && op.precedence < topOp.precedence) {
                            outputQueue.append(operatorStack.removeLast())
                        } else {
                            break
                        }
                    } else if case .function = top {
                        outputQueue.append(operatorStack.removeLast())
                    } else {
                        break
                    }
                }
                operatorStack.append(token)

            case .leftParen:
                operatorStack.append(token)

            case .rightParen:
                while let top = operatorStack.last, top != .leftParen {
                    outputQueue.append(operatorStack.removeLast())
                }
                guard operatorStack.last == .leftParen else {
                    throw CalcError.mismatchedParentheses
                }
                operatorStack.removeLast() // Remove left paren
                // If top is a function, pop it to output
                if let top = operatorStack.last, case .function = top {
                    outputQueue.append(operatorStack.removeLast())
                }
            }
        }

        while let top = operatorStack.last {
            if top == .leftParen || top == .rightParen {
                throw CalcError.mismatchedParentheses
            }
            outputQueue.append(operatorStack.removeLast())
        }

        // Evaluate RPN
        var evalStack: [Decimal] = []

        for token in outputQueue {
            switch token {
            case .number(let numStr):
                guard let value = Decimal(string: numStr) else {
                    throw CalcError.invalidExpression
                }
                evalStack.append(value)

            case .op(let op):
                guard evalStack.count >= 2 else {
                    throw CalcError.invalidExpression
                }
                let rhs = evalStack.removeLast()
                let lhs = evalStack.removeLast()
                let result = try op.apply(lhs, rhs)
                evalStack.append(result)

            case .function(let fn):
                guard let value = evalStack.last else {
                    throw CalcError.invalidExpression
                }
                evalStack.removeLast()
                let result = try fn.apply(value)
                evalStack.append(result)

            case .percent, .leftParen, .rightParen:
                throw CalcError.invalidExpression
            }
        }

        guard evalStack.count == 1 else {
            throw CalcError.invalidExpression
        }
        return evalStack[0]
    }
}
