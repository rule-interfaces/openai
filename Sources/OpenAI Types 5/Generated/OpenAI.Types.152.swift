public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    public enum BetaResponsesUserInputContent: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        indirect case betaInputAudioParam(OpenAI.BetaInputAudioParam)
        indirect case betaVideoReferenceParam(OpenAI.BetaVideoReferenceParam)
        case other(JSON)
    }
}

extension OpenAI.BetaResponsesUserInputContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                if true {
                    do throws(JSON.Error) {
                        return .betaInputAudioParam(try OpenAI.BetaInputAudioParam.coder.parse(json: json))
                    } catch {}
                }
                if true { return .betaVideoReferenceParam(try OpenAI.BetaVideoReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                case .betaInputAudioParam(let value): try OpenAI.BetaInputAudioParam.coder.json(value)
                case .betaVideoReferenceParam(let value): try OpenAI.BetaVideoReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
