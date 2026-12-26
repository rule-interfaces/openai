public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionScoreQuestionParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionScoreQuestionParam.TypeValue
        public var instructions: OpenAI.LiveDecisionScoreQuestionParam.Instructions
        public var levels: [OpenAI.LiveDecisionScoreLevelParam]
        public var name: String?

        public init(instructions: OpenAI.LiveDecisionScoreQuestionParam.Instructions, levels: [OpenAI.LiveDecisionScoreLevelParam], name: String? = nil) {
            self.instructions = instructions
            self.levels = levels
            self.name = name
            self.type = .score
        }

        private init(
            type: OpenAI.LiveDecisionScoreQuestionParam.TypeValue,
            instructions: OpenAI.LiveDecisionScoreQuestionParam.Instructions,
            levels: [OpenAI.LiveDecisionScoreLevelParam],
            name: String?
        ) {
            self.type = type
            self.instructions = instructions
            self.levels = levels
            self.name = name
        }
    }
}

extension OpenAI.LiveDecisionScoreQuestionParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionScoreQuestionParam.Instructions.List {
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

extension OpenAI.LiveDecisionScoreQuestionParam.Instructions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.LiveDecisionScoreQuestionParam.Instructions.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.LiveDecisionScoreQuestionParam.Instructions.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDecisionScoreQuestionParam.Instructions {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionInputTextParam(OpenAI.LiveDecisionInputTextParam)
        indirect case liveDecisionInputImageParam(OpenAI.LiveDecisionInputImageParam)
        indirect case liveDecisionInputJsonParam(OpenAI.LiveDecisionInputJsonParam)
        case other(JSON)
    }
}

extension OpenAI.LiveDecisionScoreQuestionParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}

extension OpenAI.LiveDecisionScoreQuestionParam {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.LiveDecisionScoreQuestionParam.Instructions.List])
        case other(JSON)
    }
}
