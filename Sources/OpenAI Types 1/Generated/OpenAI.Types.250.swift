public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCallChunk: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var id: String?
        public var type: String?
        public var function: OpenAI.ChatCompletionMessageToolCallChunk.Function?

        public init(index: Int64, id: String? = nil, type: String? = nil, function: OpenAI.ChatCompletionMessageToolCallChunk.Function? = nil) {
            self.index = index
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionMessageToolCallChunk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arguments: String?

        public init(name: String? = nil, arguments: String? = nil) {
            self.name = name
            self.arguments = arguments
        }
    }
}
