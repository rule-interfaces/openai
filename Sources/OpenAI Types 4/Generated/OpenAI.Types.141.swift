public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionToolCall.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var status: OpenAI.BetaFunctionToolCall.Status?
        public var async: Bool?

        public init(
            callId: String,
            name: String,
            arguments: String,
            agent: OpenAI.BetaAgentTag? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            status: OpenAI.BetaFunctionToolCall.Status? = nil,
            async: Bool? = nil
        ) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.status = status
            self.async = async
            self.type = .functionCall
        }

        private init(
            type: OpenAI.BetaFunctionToolCall.TypeValue,
            callId: String,
            name: String,
            arguments: String,
            agent: OpenAI.BetaAgentTag?,
            id: String?,
            caller: OpenAI.BetaToolCallCaller?,
            namespace: String?,
            status: OpenAI.BetaFunctionToolCall.Status?,
            async: Bool?
        ) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.status = status
            self.async = async
        }
    }
}

extension OpenAI.BetaFunctionToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionToolCall.Status {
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

extension OpenAI.BetaFunctionToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenAI.BetaFunctionToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
