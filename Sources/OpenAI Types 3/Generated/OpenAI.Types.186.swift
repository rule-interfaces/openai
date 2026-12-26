public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolSearchCall.TypeValue
        public var id: String
        public var execution: OpenAI.BetaToolSearchCall.Execution
        public var arguments: JSON
        public var status: OpenAI.BetaToolSearchCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var callId: String?
        public var createdBy: String?

        public init(
            id: String,
            execution: OpenAI.BetaToolSearchCall.Execution,
            arguments: JSON,
            status: OpenAI.BetaToolSearchCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            callId: String? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.execution = execution
            self.arguments = arguments
            self.status = status
            self.agent = agent
            self.callId = callId
            self.createdBy = createdBy
            self.type = .toolSearchCall
        }

        private init(
            type: OpenAI.BetaToolSearchCall.TypeValue,
            id: String,
            execution: OpenAI.BetaToolSearchCall.Execution,
            arguments: JSON,
            status: OpenAI.BetaToolSearchCall.Status,
            agent: OpenAI.BetaAgentTag?,
            callId: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.execution = execution
            self.arguments = arguments
            self.status = status
            self.agent = agent
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaToolSearchCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolSearchCall.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaToolSearchCall.Status {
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

extension OpenAI.BetaToolSearchCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}

extension OpenAI.BetaToolSearchCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.BetaToolSearchCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
