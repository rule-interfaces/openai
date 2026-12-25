public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var callId: String
        public var name: String
        public var arguments: String
        public var status: OpenAI.FunctionToolCallResource.Status
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var async: Bool?
        public var createdBy: String?

        public init(
            id: String,
            type: String,
            callId: String,
            name: String,
            arguments: String,
            status: OpenAI.FunctionToolCallResource.Status,
            caller: OpenAI.ToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionToolCallResource {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var output: OpenAI.FunctionToolCallOutputResource.Output
        public var status: OpenAI.FunctionToolCallOutputResource.Status
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var createdBy: String?

        public init(
            id: String,
            type: String,
            output: OpenAI.FunctionToolCallOutputResource.Output,
            status: OpenAI.FunctionToolCallOutputResource.Status,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            createdBy: String? = nil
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

extension OpenAI.FunctionToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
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
}

extension OpenAI.FunctionToolCallOutputResource {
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
