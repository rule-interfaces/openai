public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictionContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: OpenAI.PredictionContent.Content

        public init(type: String, content: OpenAI.PredictionContent.Content) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.PredictionContent {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: OpenAI.FunctionObject

        public init(type: String, function: OpenAI.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}
