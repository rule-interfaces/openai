public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionParamPredicate: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: OpenAI.QuestionParamPredicate.Instructions
        public var name: String?

        public init(type: String, instructions: OpenAI.QuestionParamPredicate.Instructions, name: String? = nil) {
            self.type = type
            self.instructions = instructions
            self.name = name
        }
    }
}

extension OpenAI.QuestionParamPredicate {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionParamChoice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: OpenAI.QuestionParamChoice.Instructions
        public var choices: [OpenAI.ChoiceOptionParam]
        public var name: String?

        public init(type: String, instructions: OpenAI.QuestionParamChoice.Instructions, choices: [OpenAI.ChoiceOptionParam], name: String? = nil) {
            self.type = type
            self.instructions = instructions
            self.choices = choices
            self.name = name
        }
    }
}

extension OpenAI.QuestionParamChoice {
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
