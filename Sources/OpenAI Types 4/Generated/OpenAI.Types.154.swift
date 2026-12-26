public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionToolCallResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaFunctionToolCallResource.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var status: OpenAI.BetaFunctionToolCallResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var async: Bool?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            name: String,
            arguments: String,
            status: OpenAI.BetaFunctionToolCallResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.agent = agent
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
            self.type = .functionCall
        }

        private init(
            id: String,
            type: OpenAI.BetaFunctionToolCallResource.TypeValue,
            callId: String,
            name: String,
            arguments: String,
            status: OpenAI.BetaFunctionToolCallResource.Status,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            namespace: String?,
            async: Bool?,
            createdBy: String?
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.agent = agent
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaFunctionToolCallResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionToolCallResource.Status {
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

extension OpenAI.BetaFunctionToolCallResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenAI.BetaFunctionToolCallResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
