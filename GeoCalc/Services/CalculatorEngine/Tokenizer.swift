import Foundation

struct Tokenizer {
    static func tokenize(_ input: String) throws -> [Token] {
        var tokens: [Token] = []
        let chars = Array(input)
        var i = 0

        while i < chars.count {
            let ch = chars[i]

            if ch.isWhitespace {
                i += 1
                continue
            }

            // Numbers
            if ch.isNumber || ch == "." {
                var numStr = String(ch)
                i += 1
                while i < chars.count && (chars[i].isNumber || chars[i] == ".") {
                    numStr.append(chars[i])
                    i += 1
                }
                tokens.append(.number(numStr))

                // Check for factorial immediately after number
                if i < chars.count && chars[i] == "!" {
                    tokens.append(.function(.factorial))
                    i += 1
                }
                continue
            }

            // Power operator
            if ch == "^" {
                tokens.append(.op(.power))
                i += 1
                continue
            }

            // Factorial after close paren handled elsewhere
            if ch == "!" {
                tokens.append(.function(.factorial))
                i += 1
                continue
            }

            // Operators
            if let op = Operator(rawValue: String(ch)) {
                // Handle unary minus
                if op == .subtract {
                    let isUnary = tokens.isEmpty ||
                        tokens.last == .leftParen ||
                        (tokens.last.map { if case .op = $0 { return true } else { return false } } ?? false)

                    if isUnary {
                        i += 1
                        if i < chars.count && (chars[i].isNumber || chars[i] == ".") {
                            var numStr = "-"
                            while i < chars.count && (chars[i].isNumber || chars[i] == ".") {
                                numStr.append(chars[i])
                                i += 1
                            }
                            tokens.append(.number(numStr))
                            continue
                        } else {
                            tokens.append(.number("0"))
                            tokens.append(.op(.subtract))
                            continue
                        }
                    }
                }
                tokens.append(.op(op))
                i += 1
                continue
            }

            // Parentheses
            if ch == "(" {
                tokens.append(.leftParen)
                i += 1
                continue
            }
            if ch == ")" {
                tokens.append(.rightParen)
                i += 1

                // Check for factorial after close paren
                if i < chars.count && chars[i] == "!" {
                    tokens.append(.function(.factorial))
                    i += 1
                }
                continue
            }

            // Percent
            if ch == "%" {
                tokens.append(.percent)
                i += 1
                continue
            }

            // Pipe for absolute value |x|
            if ch == "|" {
                // Find matching pipe
                tokens.append(.function(.abs))
                tokens.append(.leftParen)
                i += 1
                continue
            }

            // Functions and constants
            if ch.isLetter {
                var funcName = ""
                while i < chars.count && chars[i].isLetter {
                    funcName.append(chars[i])
                    i += 1
                }

                let lower = funcName.lowercased()

                // Constants
                if lower == "pi" || funcName == "π" {
                    tokens.append(.number("3.14159265358979"))
                    continue
                }
                if lower == "e" && (i >= chars.count || !chars[i].isLetter) {
                    tokens.append(.number("2.71828182845905"))
                    continue
                }

                // Functions
                if let fn = MathFunction(rawValue: lower) {
                    tokens.append(.function(fn))
                    continue
                }

                throw CalcError.invalidExpression
            }

            // Handle π and other unicode
            if ch == "π" {
                tokens.append(.number("3.14159265358979"))
                i += 1
                continue
            }

            throw CalcError.invalidExpression
        }

        return tokens
    }
}
