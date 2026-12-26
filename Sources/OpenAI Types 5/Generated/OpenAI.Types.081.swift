public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    public enum AnswerResource: Hashable, Sendable, JSON.Coded {
        indirect case answerResourcePredicate(OpenAI.AnswerResourcePredicate)
        indirect case answerResourceChoice(OpenAI.AnswerResourceChoice)
        indirect case answerResourceScore(OpenAI.AnswerResourceScore)
        indirect case answerResourceRefusal(OpenAI.AnswerResourceRefusal)
        case other(JSON)
    }
}

extension OpenAI.AnswerResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .answerResourceChoice(try OpenAI.AnswerResourceChoice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .answerResourceScore(try OpenAI.AnswerResourceScore.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predicate") { return .answerResourcePredicate(try OpenAI.AnswerResourcePredicate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .answerResourceRefusal(try OpenAI.AnswerResourceRefusal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .answerResourcePredicate(let value): try OpenAI.AnswerResourcePredicate.coder.json(value)
                case .answerResourceChoice(let value): try OpenAI.AnswerResourceChoice.coder.json(value)
                case .answerResourceScore(let value): try OpenAI.AnswerResourceScore.coder.json(value)
                case .answerResourceRefusal(let value): try OpenAI.AnswerResourceRefusal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
