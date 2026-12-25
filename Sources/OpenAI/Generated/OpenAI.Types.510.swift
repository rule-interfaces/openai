public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncrementalToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var add: [OpenAI.ConfigurationToolEntry]?
        public var remove: [OpenAI.ConfigurationToolRef]?

        public init(add: [OpenAI.ConfigurationToolEntry]? = nil, remove: [OpenAI.ConfigurationToolRef]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputTimeoutOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputExitOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var exitCode: Int64

        public init(type: String, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension OpenAI {
    public enum EvalItemContentItem: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case evalItemContentOutputText(OpenAI.EvalItemContentOutputText)
        indirect case evalItemInputImage(OpenAI.EvalItemInputImage)
        indirect case inputAudio(OpenAI.InputAudio)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("output_text") { return .evalItemContentOutputText(try OpenAI.EvalItemContentOutputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .evalItemInputImage(try OpenAI.EvalItemInputImage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenAI.InputAudio.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                    case .evalItemContentOutputText(let value): try OpenAI.EvalItemContentOutputText.coder.json(value)
                    case .evalItemInputImage(let value): try OpenAI.EvalItemInputImage.coder.json(value)
                    case .inputAudio(let value): try OpenAI.InputAudio.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
