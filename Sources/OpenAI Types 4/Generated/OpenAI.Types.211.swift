public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum BetaReturnedInputContent: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        indirect case betaInputAudioContent(OpenAI.BetaInputAudioContent)
        indirect case betaInputVideoReference(OpenAI.BetaInputVideoReference)
        case other(JSON)
    }
}

extension OpenAI.BetaReturnedInputContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video_reference") { return .betaInputVideoReference(try OpenAI.BetaInputVideoReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .betaInputAudioContent(try OpenAI.BetaInputAudioContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                case .betaInputAudioContent(let value): try OpenAI.BetaInputAudioContent.coder.json(value)
                case .betaInputVideoReference(let value): try OpenAI.BetaInputVideoReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
