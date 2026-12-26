public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaFunctionShellCallItemParam.TypeValue
        public var action: OpenAI.BetaFunctionShellActionParam
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaFunctionShellCallItemParam.Status?
        public var environment: OpenAI.BetaFunctionShellCallItemParam.Environment?

        public init(
            callId: String,
            action: OpenAI.BetaFunctionShellActionParam,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaFunctionShellCallItemParam.Status? = nil,
            environment: OpenAI.BetaFunctionShellCallItemParam.Environment? = nil
        ) {
            self.callId = callId
            self.action = action
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
            self.environment = environment
            self.type = .shellCall
        }

        private init(
            callId: String,
            type: OpenAI.BetaFunctionShellCallItemParam.TypeValue,
            action: OpenAI.BetaFunctionShellActionParam,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            status: OpenAI.BetaFunctionShellCallItemParam.Status?,
            environment: OpenAI.BetaFunctionShellCallItemParam.Environment?
        ) {
            self.callId = callId
            self.type = type
            self.action = action
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
            self.environment = environment
        }
    }
}

extension OpenAI.BetaFunctionShellCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallItemParam.Status {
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

extension OpenAI.BetaFunctionShellCallItemParam.Environment {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") { return .betaContainerReferenceParam(try OpenAI.BetaContainerReferenceParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local") { return .betaLocalEnvironmentParam(try OpenAI.BetaLocalEnvironmentParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaLocalEnvironmentParam(let value): try OpenAI.BetaLocalEnvironmentParam.coder.json(value)
                case .betaContainerReferenceParam(let value): try OpenAI.BetaContainerReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaFunctionShellCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}

extension OpenAI.BetaFunctionShellCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaFunctionShellCallItemParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case betaLocalEnvironmentParam(OpenAI.BetaLocalEnvironmentParam)
        indirect case betaContainerReferenceParam(OpenAI.BetaContainerReferenceParam)
        case other(JSON)
    }
}
