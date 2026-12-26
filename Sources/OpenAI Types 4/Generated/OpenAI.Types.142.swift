public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellCall.TypeValue
        public var id: String
        public var callId: String
        public var action: OpenAI.BetaFunctionShellAction
        public var status: OpenAI.BetaFunctionShellCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var environment: OpenAI.BetaFunctionShellCall.Environment?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            action: OpenAI.BetaFunctionShellAction,
            status: OpenAI.BetaFunctionShellCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            environment: OpenAI.BetaFunctionShellCall.Environment? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.agent = agent
            self.caller = caller
            self.environment = environment
            self.createdBy = createdBy
            self.type = .shellCall
        }

        private init(
            type: OpenAI.BetaFunctionShellCall.TypeValue,
            id: String,
            callId: String,
            action: OpenAI.BetaFunctionShellAction,
            status: OpenAI.BetaFunctionShellCall.Status,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            environment: OpenAI.BetaFunctionShellCall.Environment?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.agent = agent
            self.caller = caller
            self.environment = environment
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaFunctionShellCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCall.Status {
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

extension OpenAI.BetaFunctionShellCall.Environment {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") { return .betaContainerReferenceResource(try OpenAI.BetaContainerReferenceResource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local") { return .betaLocalEnvironmentResource(try OpenAI.BetaLocalEnvironmentResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaLocalEnvironmentResource(let value): try OpenAI.BetaLocalEnvironmentResource.coder.json(value)
                case .betaContainerReferenceResource(let value): try OpenAI.BetaContainerReferenceResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaFunctionShellCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}

extension OpenAI.BetaFunctionShellCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaFunctionShellCall {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case betaLocalEnvironmentResource(OpenAI.BetaLocalEnvironmentResource)
        indirect case betaContainerReferenceResource(OpenAI.BetaContainerReferenceResource)
        case other(JSON)
    }
}
