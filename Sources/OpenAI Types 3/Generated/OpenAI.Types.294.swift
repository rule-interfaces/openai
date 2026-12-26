public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionPredicateQuestionParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionPredicateQuestionParam.TypeValue
        public var instructions: OpenAI.LiveDecisionPredicateQuestionParam.Instructions
        public var name: String?

        public init(instructions: OpenAI.LiveDecisionPredicateQuestionParam.Instructions, name: String? = nil) {
            self.instructions = instructions
            self.name = name
            self.type = .predicate
        }

        private init(type: OpenAI.LiveDecisionPredicateQuestionParam.TypeValue, instructions: OpenAI.LiveDecisionPredicateQuestionParam.Instructions, name: String?) {
            self.type = type
            self.instructions = instructions
            self.name = name
        }
    }
}

extension OpenAI.LiveDecisionPredicateQuestionParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionPredicateQuestionParam.Instructions.List {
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

extension OpenAI.LiveDecisionPredicateQuestionParam.Instructions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.LiveDecisionPredicateQuestionParam.Instructions.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.LiveDecisionPredicateQuestionParam.Instructions.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDecisionPredicateQuestionParam.Instructions {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionInputTextParam(OpenAI.LiveDecisionInputTextParam)
        indirect case liveDecisionInputImageParam(OpenAI.LiveDecisionInputImageParam)
        indirect case liveDecisionInputJsonParam(OpenAI.LiveDecisionInputJsonParam)
        case other(JSON)
    }
}

extension OpenAI.LiveDecisionPredicateQuestionParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicate
    }
}

extension OpenAI.LiveDecisionPredicateQuestionParam {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.LiveDecisionPredicateQuestionParam.Instructions.List])
        case other(JSON)
    }
}
