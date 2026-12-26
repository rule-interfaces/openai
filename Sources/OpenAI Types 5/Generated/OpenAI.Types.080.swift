public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuestionParamScore: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.QuestionParamScore.TypeValue
        public var instructions: OpenAI.QuestionParamScore.Instructions
        public var levels: [OpenAI.ScoreLevelParam]
        public var name: String?

        public init(instructions: OpenAI.QuestionParamScore.Instructions, levels: [OpenAI.ScoreLevelParam], name: String? = nil) {
            self.instructions = instructions
            self.levels = levels
            self.name = name
            self.type = .score
        }

        private init(type: OpenAI.QuestionParamScore.TypeValue, instructions: OpenAI.QuestionParamScore.Instructions, levels: [OpenAI.ScoreLevelParam], name: String?) {
            self.type = type
            self.instructions = instructions
            self.levels = levels
            self.name = name
        }
    }
}

extension OpenAI.QuestionParamScore.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.QuestionParamScore.Instructions {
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

extension OpenAI.QuestionParamScore {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}

extension OpenAI.QuestionParamScore {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionQuestionInputPart])
        case other(JSON)
    }
}
