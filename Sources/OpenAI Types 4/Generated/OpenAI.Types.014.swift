public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictionContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PredictionContent.TypeValue
        public var content: OpenAI.PredictionContent.Content

        public init(content: OpenAI.PredictionContent.Content) {
            self.content = content
            self.type = .content
        }

        private init(type: OpenAI.PredictionContent.TypeValue, content: OpenAI.PredictionContent.Content) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.PredictionContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PredictionContent.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.ChatCompletionRequestMessageContentPartText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.ChatCompletionRequestMessageContentPartText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.PredictionContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}

extension OpenAI.PredictionContent {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}
