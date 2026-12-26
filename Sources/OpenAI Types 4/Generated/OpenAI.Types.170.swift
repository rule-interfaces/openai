public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ChatCompletionRequestAssistantMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestMessageContentPartText(OpenAI.ChatCompletionRequestMessageContentPartText)
        indirect case chatCompletionRequestMessageContentPartRefusal(OpenAI.ChatCompletionRequestMessageContentPartRefusal)
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestAssistantMessageContentPart {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") {
                    return .chatCompletionRequestMessageContentPartText(try OpenAI.ChatCompletionRequestMessageContentPartText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refusal") {
                    return .chatCompletionRequestMessageContentPartRefusal(try OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionRequestMessageContentPartText(let value): try OpenAI.ChatCompletionRequestMessageContentPartText.coder.json(value)
                case .chatCompletionRequestMessageContentPartRefusal(let value): try OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
