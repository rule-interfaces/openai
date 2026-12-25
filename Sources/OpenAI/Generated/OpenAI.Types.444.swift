public import JSON
public import JSON_Macros

extension OpenAI {
    public enum DecisionQuestionInputPart: Hashable, Sendable, JSON.Coded {
        indirect case decisionQuestionInputText(OpenAI.DecisionQuestionInputText)
        indirect case decisionQuestionInputImage(OpenAI.DecisionQuestionInputImage)
        indirect case decisionInputJson(OpenAI.DecisionInputJson)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceOptionParam: Hashable, Sendable, JSON.Coded {
        public var value: OpenAI.ChoiceValueParam
        public var description: String?

        public init(value: OpenAI.ChoiceValueParam, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreLevelParam: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var description: String?

        public init(label: String, description: String? = nil) {
            self.label = label
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourcePredicate: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var probability: Double
        public var name: String?

        public init(type: String, probability: Double, name: String? = nil) {
            self.type = type
            self.probability = probability
            self.name = name
        }
    }
}
