public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionShellCall.TypeValue
        public var id: String
        public var callId: String
        public var action: OpenAI.FunctionShellAction
        public var status: OpenAI.FunctionShellCall.Status
        public var caller: OpenAI.ToolCallCaller?
        public var environment: OpenAI.FunctionShellCall.Environment?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            action: OpenAI.FunctionShellAction,
            status: OpenAI.FunctionShellCall.Status,
            caller: OpenAI.ToolCallCaller? = nil,
            environment: OpenAI.FunctionShellCall.Environment? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.caller = caller
            self.environment = environment
            self.createdBy = createdBy
            self.type = .shellCall
        }

        private init(
            type: OpenAI.FunctionShellCall.TypeValue,
            id: String,
            callId: String,
            action: OpenAI.FunctionShellAction,
            status: OpenAI.FunctionShellCall.Status,
            caller: OpenAI.ToolCallCaller?,
            environment: OpenAI.FunctionShellCall.Environment?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.caller = caller
            self.environment = environment
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionShellCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionShellCall.Status {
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

extension OpenAI.FunctionShellCall.Environment {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") { return .containerReferenceResource(try OpenAI.ContainerReferenceResource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local") { return .localEnvironmentResource(try OpenAI.LocalEnvironmentResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .localEnvironmentResource(let value): try OpenAI.LocalEnvironmentResource.coder.json(value)
                case .containerReferenceResource(let value): try OpenAI.ContainerReferenceResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FunctionShellCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}

extension OpenAI.FunctionShellCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.FunctionShellCall {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case localEnvironmentResource(OpenAI.LocalEnvironmentResource)
        indirect case containerReferenceResource(OpenAI.ContainerReferenceResource)
        case other(JSON)
    }
}
