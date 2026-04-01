import Foundation

protocol CalculatorEngineProtocol {
    func evaluate(expression: String) -> Result<Decimal, CalcError>
}

struct CalculatorEngine: CalculatorEngineProtocol {
    func evaluate(expression: String) -> Result<Decimal, CalcError> {
        guard !expression.isEmpty else {
            return .failure(.invalidExpression)
        }
        do {
            let tokens = try Tokenizer.tokenize(expression)
            guard !tokens.isEmpty else {
                return .failure(.invalidExpression)
            }
            let result = try Evaluator.evaluate(tokens)
            return .success(result)
        } catch let error as CalcError {
            return .failure(error)
        } catch {
            return .failure(.invalidExpression)
        }
    }
}
