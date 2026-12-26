public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum QuestionParam: Hashable, Sendable, JSON.Coded {
        indirect case questionParamPredicate(OpenAI.QuestionParamPredicate)
        indirect case questionParamChoice(OpenAI.QuestionParamChoice)
        indirect case questionParamScore(OpenAI.QuestionParamScore)
        case other(JSON)
    }
}

extension OpenAI.QuestionParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .questionParamChoice(try OpenAI.QuestionParamChoice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .questionParamScore(try OpenAI.QuestionParamScore.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predicate") { return .questionParamPredicate(try OpenAI.QuestionParamPredicate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .questionParamPredicate(let value): try OpenAI.QuestionParamPredicate.coder.json(value)
                case .questionParamChoice(let value): try OpenAI.QuestionParamChoice.coder.json(value)
                case .questionParamScore(let value): try OpenAI.QuestionParamScore.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
