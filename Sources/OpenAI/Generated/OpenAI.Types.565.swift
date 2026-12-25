public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionChoiceQuestionParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: OpenAI.LiveDecisionChoiceQuestionParam.Instructions
        public var choices: [OpenAI.LiveDecisionChoiceParam]
        public var name: String?

        public init(type: String, instructions: OpenAI.LiveDecisionChoiceQuestionParam.Instructions, choices: [OpenAI.LiveDecisionChoiceParam], name: String? = nil) {
            self.type = type
            self.instructions = instructions
            self.choices = choices
            self.name = name
        }
    }
}

extension OpenAI.LiveDecisionChoiceQuestionParam.Instructions {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionInputTextParam(OpenAI.LiveDecisionInputTextParam)
        indirect case liveDecisionInputImageParam(OpenAI.LiveDecisionInputImageParam)
        indirect case liveDecisionInputJsonParam(OpenAI.LiveDecisionInputJsonParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .liveDecisionInputTextParam(try OpenAI.LiveDecisionInputTextParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .liveDecisionInputImageParam(try OpenAI.LiveDecisionInputImageParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_json") { return .liveDecisionInputJsonParam(try OpenAI.LiveDecisionInputJsonParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveDecisionInputTextParam(let value): try OpenAI.LiveDecisionInputTextParam.coder.json(value)
                    case .liveDecisionInputImageParam(let value): try OpenAI.LiveDecisionInputImageParam.coder.json(value)
                    case .liveDecisionInputJsonParam(let value): try OpenAI.LiveDecisionInputJsonParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.LiveDecisionChoiceQuestionParam {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.LiveDecisionChoiceQuestionParam.Instructions.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.LiveDecisionChoiceQuestionParam.Instructions.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.LiveDecisionChoiceQuestionParam.Instructions.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
