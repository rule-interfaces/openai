public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionParamScore: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: OpenAI.QuestionParamScore.Instructions
        public var levels: [OpenAI.ScoreLevelParam]
        public var name: String?

        public init(type: String, instructions: OpenAI.QuestionParamScore.Instructions, levels: [OpenAI.ScoreLevelParam], name: String? = nil) {
            self.type = type
            self.instructions = instructions
            self.levels = levels
            self.name = name
        }
    }
}

extension OpenAI.QuestionParamScore {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionQuestionInputPart])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.DecisionQuestionInputPart.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.DecisionQuestionInputPart.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum AnswerResource: Hashable, Sendable, JSON.Coded {
        indirect case answerResourcePredicate(OpenAI.AnswerResourcePredicate)
        indirect case answerResourceChoice(OpenAI.AnswerResourceChoice)
        indirect case answerResourceScore(OpenAI.AnswerResourceScore)
        indirect case answerResourceRefusal(OpenAI.AnswerResourceRefusal)
        case other(JSON)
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
}
