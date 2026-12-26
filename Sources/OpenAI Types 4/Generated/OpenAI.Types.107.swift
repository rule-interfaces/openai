public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum FunctionAndCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        indirect case toolAudioContent(OpenAI.ToolAudioContent)
        case other(JSON)
    }
}

extension OpenAI.FunctionAndCustomToolCallOutput {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_audio") { return .toolAudioContent(try OpenAI.ToolAudioContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                case .toolAudioContent(let value): try OpenAI.ToolAudioContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
