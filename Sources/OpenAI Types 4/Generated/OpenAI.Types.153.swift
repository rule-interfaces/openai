public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCallResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolCallResource.TypeValue
        public var id: String
        public var callId: String
        public var name: String
        public var input: String
        public var status: OpenAI.BetaCustomToolCallResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var async: Bool?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            name: String,
            input: String,
            status: OpenAI.BetaCustomToolCallResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.agent = agent
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
            self.type = .customToolCall
        }

        private init(
            type: OpenAI.BetaCustomToolCallResource.TypeValue,
            id: String,
            callId: String,
            name: String,
            input: String,
            status: OpenAI.BetaCustomToolCallResource.Status,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            namespace: String?,
            async: Bool?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.agent = agent
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaCustomToolCallResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolCallResource.Status {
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

extension OpenAI.BetaCustomToolCallResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}

extension OpenAI.BetaCustomToolCallResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
