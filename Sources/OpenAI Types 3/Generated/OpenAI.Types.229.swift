public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum DecisionQuestionInputPart: Hashable, Sendable, JSON.Coded {
        indirect case decisionQuestionInputText(OpenAI.DecisionQuestionInputText)
        indirect case decisionQuestionInputImage(OpenAI.DecisionQuestionInputImage)
        indirect case decisionInputJson(OpenAI.DecisionInputJson)
        case other(JSON)
    }
}

extension OpenAI.DecisionQuestionInputPart {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .decisionQuestionInputText(try OpenAI.DecisionQuestionInputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .decisionQuestionInputImage(try OpenAI.DecisionQuestionInputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_json") { return .decisionInputJson(try OpenAI.DecisionInputJson.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionQuestionInputText(let value): try OpenAI.DecisionQuestionInputText.coder.json(value)
                case .decisionQuestionInputImage(let value): try OpenAI.DecisionQuestionInputImage.coder.json(value)
                case .decisionInputJson(let value): try OpenAI.DecisionInputJson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
