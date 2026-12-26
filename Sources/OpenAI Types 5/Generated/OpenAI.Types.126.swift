public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolCallOutputResource.TypeValue
        public var id: String
        public var callId: String
        public var output: OpenAI.CustomToolCallOutputResource.Output
        public var status: OpenAI.CustomToolCallOutputResource.Status
        public var caller: OpenAI.ToolCallCallerParam?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            output: OpenAI.CustomToolCallOutputResource.Output,
            status: OpenAI.CustomToolCallOutputResource.Status,
            caller: OpenAI.ToolCallCallerParam? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.caller = caller
            self.createdBy = createdBy
            self.type = .customToolCallOutput
        }

        private init(
            type: OpenAI.CustomToolCallOutputResource.TypeValue,
            id: String,
            callId: String,
            output: OpenAI.CustomToolCallOutputResource.Output,
            status: OpenAI.CustomToolCallOutputResource.Status,
            caller: OpenAI.ToolCallCallerParam?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.CustomToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolCallOutputResource.Output {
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

extension OpenAI.CustomToolCallOutputResource.Status {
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

extension OpenAI.CustomToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.CustomToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.CustomToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
