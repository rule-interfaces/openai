public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.FunctionToolCallOutputResource.TypeValue
        public var output: OpenAI.FunctionToolCallOutputResource.Output
        public var status: OpenAI.FunctionToolCallOutputResource.Status
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var createdBy: String?

        public init(
            id: String,
            output: OpenAI.FunctionToolCallOutputResource.Output,
            status: OpenAI.FunctionToolCallOutputResource.Status,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.output = output
            self.status = status
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.createdBy = createdBy
            self.type = .functionCallOutput
        }

        private init(
            id: String,
            type: OpenAI.FunctionToolCallOutputResource.TypeValue,
            output: OpenAI.FunctionToolCallOutputResource.Output,
            status: OpenAI.FunctionToolCallOutputResource.Status,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.ToolCallCallerParam?,
            createdBy: String?
        ) {
            self.id = id
            self.type = type
            self.output = output
            self.status = status
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionToolCallOutputResource.Output {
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

extension OpenAI.FunctionToolCallOutputResource.Status {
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

extension OpenAI.FunctionToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.FunctionToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.FunctionToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
