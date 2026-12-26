public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_5

extension OpenAI {
    public enum ResponsesUserInputContent: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        indirect case inputAudioParam(OpenAI.InputAudioParam)
        indirect case videoReferenceParam(OpenAI.VideoReferenceParam)
        case other(JSON)
    }
}

extension OpenAI.ResponsesUserInputContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                if true {
                    do throws(JSON.Error) {
                        return .inputAudioParam(try OpenAI.InputAudioParam.coder.parse(json: json))
                    } catch {}
                }
                if true { return .videoReferenceParam(try OpenAI.VideoReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                case .inputAudioParam(let value): try OpenAI.InputAudioParam.coder.json(value)
                case .videoReferenceParam(let value): try OpenAI.VideoReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
