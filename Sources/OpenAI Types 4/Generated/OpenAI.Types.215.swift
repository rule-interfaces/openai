public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum LiveDecisionQuestion: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionChoiceQuestionParam(OpenAI.LiveDecisionChoiceQuestionParam)
        indirect case liveDecisionPredicateQuestionParam(OpenAI.LiveDecisionPredicateQuestionParam)
        indirect case liveDecisionScoreQuestionParam(OpenAI.LiveDecisionScoreQuestionParam)
        case other(JSON)
    }
}

extension OpenAI.LiveDecisionQuestion {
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
