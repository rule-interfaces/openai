public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModeration: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.ChatCompletionModeration.Input
        public var output: OpenAI.ChatCompletionModeration.Output

        public init(input: OpenAI.ChatCompletionModeration.Input, output: OpenAI.ChatCompletionModeration.Output) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.ChatCompletionModeration {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionModerationResults(OpenAI.ChatCompletionModerationResults)
        indirect case chatCompletionModerationError(OpenAI.ChatCompletionModerationError)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("moderation_results") { return .chatCompletionModerationResults(try OpenAI.ChatCompletionModerationResults.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("error") { return .chatCompletionModerationError(try OpenAI.ChatCompletionModerationError.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionModerationResults(let value): try OpenAI.ChatCompletionModerationResults.coder.json(value)
                    case .chatCompletionModerationError(let value): try OpenAI.ChatCompletionModerationError.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ChatCompletionModeration {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionModerationResults(OpenAI.ChatCompletionModerationResults)
        indirect case chatCompletionModerationError(OpenAI.ChatCompletionModerationError)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("moderation_results") { return .chatCompletionModerationResults(try OpenAI.ChatCompletionModerationResults.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("error") { return .chatCompletionModerationError(try OpenAI.ChatCompletionModerationError.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionModerationResults(let value): try OpenAI.ChatCompletionModerationResults.coder.json(value)
                    case .chatCompletionModerationError(let value): try OpenAI.ChatCompletionModerationError.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mediaType: String
        public var data: String

        public init(type: String, mediaType: String, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}
