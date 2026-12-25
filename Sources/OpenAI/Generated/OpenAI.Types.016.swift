public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesFunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var output: [OpenAI.ResponsesFunctionCallOutputItemParam.Output]
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.ResponsesFunctionCallOutputItemParam.Status?

        public init(
            type: String,
            output: [OpenAI.ResponsesFunctionCallOutputItemParam.Output],
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.ResponsesFunctionCallOutputItemParam.Status? = nil
        ) {
            self.type = type
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        indirect case object(OpenAI.ResponsesFunctionCallOutputItemParam.Output.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .object(try OpenAI.ResponsesFunctionCallOutputItemParam.Output.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                    case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                    case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                    case .object(let value): try OpenAI.ResponsesFunctionCallOutputItemParam.Output.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
