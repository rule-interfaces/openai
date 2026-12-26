public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Moderation: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.Moderation.Input
        public var output: OpenAI.Moderation.Output

        public init(input: OpenAI.Moderation.Input, output: OpenAI.Moderation.Output) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.Moderation.Input {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("moderation_result") { return .moderationResultBody(try OpenAI.ModerationResultBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .moderationErrorBody(try OpenAI.ModerationErrorBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .moderationResultBody(let value): try OpenAI.ModerationResultBody.coder.json(value)
                case .moderationErrorBody(let value): try OpenAI.ModerationErrorBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Moderation.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("moderation_result") { return .moderationResultBody(try OpenAI.ModerationResultBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .moderationErrorBody(try OpenAI.ModerationErrorBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .moderationResultBody(let value): try OpenAI.ModerationResultBody.coder.json(value)
                case .moderationErrorBody(let value): try OpenAI.ModerationErrorBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Moderation {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case moderationResultBody(OpenAI.ModerationResultBody)
        indirect case moderationErrorBody(OpenAI.ModerationErrorBody)
        case other(JSON)
    }
}

extension OpenAI.Moderation {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case moderationResultBody(OpenAI.ModerationResultBody)
        indirect case moderationErrorBody(OpenAI.ModerationErrorBody)
        case other(JSON)
    }
}
