public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionCallOutputItemParam.TypeValue
        public var output: OpenAI.FunctionCallOutputItemParam.Output
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionCallOutputItemParam.Status?

        public init(
            output: OpenAI.FunctionCallOutputItemParam.Output,
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionCallOutputItemParam.Status? = nil
        ) {
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            type: OpenAI.FunctionCallOutputItemParam.TypeValue,
            output: OpenAI.FunctionCallOutputItemParam.Output,
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.ToolCallCallerParam?,
            status: OpenAI.FunctionCallOutputItemParam.Status?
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

extension OpenAI.FunctionCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionCallOutputItemParam.Output.List {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FunctionCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.FunctionCallOutputItemParam.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.FunctionCallOutputItemParam.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FunctionCallOutputItemParam.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        case other(JSON)
    }
}

extension OpenAI.FunctionCallOutputItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.FunctionCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.FunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionCallOutputItemParam.Output.List])
        case other(JSON)
    }
}

extension OpenAI.FunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
