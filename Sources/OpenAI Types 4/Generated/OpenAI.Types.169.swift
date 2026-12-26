public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ChatCompletionRequestUserMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestMessageContentPartText(OpenAI.ChatCompletionRequestMessageContentPartText)
        indirect case chatCompletionRequestMessageContentPartImage(OpenAI.ChatCompletionRequestMessageContentPartImage)
        indirect case chatCompletionRequestMessageContentPartAudio(OpenAI.ChatCompletionRequestMessageContentPartAudio)
        indirect case chatCompletionRequestMessageContentPartFile(OpenAI.ChatCompletionRequestMessageContentPartFile)
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionRequestUserMessageContentPart {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") {
                    return .chatCompletionRequestMessageContentPartText(try OpenAI.ChatCompletionRequestMessageContentPartText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image_url") {
                    return .chatCompletionRequestMessageContentPartImage(try OpenAI.ChatCompletionRequestMessageContentPartImage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_audio") {
                    return .chatCompletionRequestMessageContentPartAudio(try OpenAI.ChatCompletionRequestMessageContentPartAudio.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file") {
                    return .chatCompletionRequestMessageContentPartFile(try OpenAI.ChatCompletionRequestMessageContentPartFile.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionRequestMessageContentPartText(let value): try OpenAI.ChatCompletionRequestMessageContentPartText.coder.json(value)
                case .chatCompletionRequestMessageContentPartImage(let value): try OpenAI.ChatCompletionRequestMessageContentPartImage.coder.json(value)
                case .chatCompletionRequestMessageContentPartAudio(let value): try OpenAI.ChatCompletionRequestMessageContentPartAudio.coder.json(value)
                case .chatCompletionRequestMessageContentPartFile(let value): try OpenAI.ChatCompletionRequestMessageContentPartFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
