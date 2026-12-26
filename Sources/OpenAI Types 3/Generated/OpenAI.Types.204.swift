public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolSearchCallItemParam.TypeValue
        public var arguments: JSON
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.BetaToolSearchCallItemParam.Execution?
        public var status: OpenAI.BetaToolSearchCallItemParam.Status?

        public init(
            arguments: JSON,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            callId: String? = nil,
            execution: OpenAI.BetaToolSearchCallItemParam.Execution? = nil,
            status: OpenAI.BetaToolSearchCallItemParam.Status? = nil
        ) {
            self.arguments = arguments
            self.agent = agent
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchCall
        }

        private init(
            type: OpenAI.BetaToolSearchCallItemParam.TypeValue,
            arguments: JSON,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            callId: String?,
            execution: OpenAI.BetaToolSearchCallItemParam.Execution?,
            status: OpenAI.BetaToolSearchCallItemParam.Status?
        ) {
            self.type = type
            self.arguments = arguments
            self.agent = agent
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension OpenAI.BetaToolSearchCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolSearchCallItemParam.Execution {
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

extension OpenAI.BetaToolSearchCallItemParam.Status {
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

extension OpenAI.BetaToolSearchCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}

extension OpenAI.BetaToolSearchCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.BetaToolSearchCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
