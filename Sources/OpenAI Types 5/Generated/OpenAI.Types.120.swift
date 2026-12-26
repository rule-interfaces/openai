public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionToolCallOutput.TypeValue
        public var output: OpenAI.FunctionToolCallOutput.Output
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionToolCallOutput.Status?

        public init(
            output: OpenAI.FunctionToolCallOutput.Output,
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionToolCallOutput.Status? = nil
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
            type: OpenAI.FunctionToolCallOutput.TypeValue,
            output: OpenAI.FunctionToolCallOutput.Output,
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.ToolCallCallerParam?,
            status: OpenAI.FunctionToolCallOutput.Status?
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

extension OpenAI.FunctionToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionToolCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FunctionToolCallOutput.Status {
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

extension OpenAI.FunctionToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.FunctionToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.FunctionToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
