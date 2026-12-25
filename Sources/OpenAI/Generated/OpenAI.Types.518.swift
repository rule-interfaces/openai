public import JSON
public import JSON_Macros

extension OpenAI {
    public enum LiveDecisionQuestion: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionChoiceQuestionParam(OpenAI.LiveDecisionChoiceQuestionParam)
        indirect case liveDecisionPredicateQuestionParam(OpenAI.LiveDecisionPredicateQuestionParam)
        indirect case liveDecisionScoreQuestionParam(OpenAI.LiveDecisionScoreQuestionParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("choice") { return .liveDecisionChoiceQuestionParam(try OpenAI.LiveDecisionChoiceQuestionParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("score") { return .liveDecisionScoreQuestionParam(try OpenAI.LiveDecisionScoreQuestionParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("predicate") { return .liveDecisionPredicateQuestionParam(try OpenAI.LiveDecisionPredicateQuestionParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveDecisionChoiceQuestionParam(let value): try OpenAI.LiveDecisionChoiceQuestionParam.coder.json(value)
                    case .liveDecisionPredicateQuestionParam(let value): try OpenAI.LiveDecisionPredicateQuestionParam.coder.json(value)
                    case .liveDecisionScoreQuestionParam(let value): try OpenAI.LiveDecisionScoreQuestionParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialInputTextContentPartParam: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: String?

        public init(text: String, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialTextContentPartParam: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: String?

        public init(text: String, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}
