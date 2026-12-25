public import JSON

extension OpenAI {
    public enum BetaConfigurationToolUpdate: Hashable, Sendable, JSON.Coded {
        indirect case betaReplaceToolUpdateParam(OpenAI.BetaReplaceToolUpdateParam)
        indirect case betaIncrementalToolUpdateParam(OpenAI.BetaIncrementalToolUpdateParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["replace"]) { return .betaReplaceToolUpdateParam(try OpenAI.BetaReplaceToolUpdateParam.coder.parse(json: json)) }
                    if json.isObject { return .betaIncrementalToolUpdateParam(try OpenAI.BetaIncrementalToolUpdateParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaReplaceToolUpdateParam(let value): try OpenAI.BetaReplaceToolUpdateParam.coder.json(value)
                    case .betaIncrementalToolUpdateParam(let value): try OpenAI.BetaIncrementalToolUpdateParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum ResponsesUserInputContent: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        indirect case any(OpenAI.InputAudioParam)
        indirect case anyValue(OpenAI.VideoReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                    if true {
                        do throws(JSON.Error) { return .any(try OpenAI.InputAudioParam.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try OpenAI.VideoReferenceParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                    case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                    case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                    case .any(let value): try OpenAI.InputAudioParam.coder.json(value)
                    case .anyValue(let value): try OpenAI.VideoReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
