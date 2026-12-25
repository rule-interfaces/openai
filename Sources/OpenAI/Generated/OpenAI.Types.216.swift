public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModeration: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.BetaModeration.Input
        public var output: OpenAI.BetaModeration.Output

        public init(input: OpenAI.BetaModeration.Input, output: OpenAI.BetaModeration.Output) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.BetaModeration {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case betaModerationResultBody(OpenAI.BetaModerationResultBody)
        indirect case betaModerationErrorBody(OpenAI.BetaModerationErrorBody)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("moderation_result") { return .betaModerationResultBody(try OpenAI.BetaModerationResultBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("error") { return .betaModerationErrorBody(try OpenAI.BetaModerationErrorBody.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaModerationResultBody(let value): try OpenAI.BetaModerationResultBody.coder.json(value)
                    case .betaModerationErrorBody(let value): try OpenAI.BetaModerationErrorBody.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaModeration {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaModerationResultBody(OpenAI.BetaModerationResultBody)
        indirect case betaModerationErrorBody(OpenAI.BetaModerationErrorBody)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("moderation_result") { return .betaModerationResultBody(try OpenAI.BetaModerationResultBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("error") { return .betaModerationErrorBody(try OpenAI.BetaModerationErrorBody.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaModerationResultBody(let value): try OpenAI.BetaModerationResultBody.coder.json(value)
                    case .betaModerationErrorBody(let value): try OpenAI.BetaModerationErrorBody.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseConversation: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
