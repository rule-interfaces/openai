public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolSearchOutputItemParam.TypeValue
        public var tools: [OpenAI.BetaToolSearchOutputTool]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var callId: String?
        public var execution: OpenAI.BetaToolSearchOutputItemParam.Execution?
        public var status: OpenAI.BetaToolSearchOutputItemParam.Status?

        public init(
            tools: [OpenAI.BetaToolSearchOutputTool],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            callId: String? = nil,
            execution: OpenAI.BetaToolSearchOutputItemParam.Execution? = nil,
            status: OpenAI.BetaToolSearchOutputItemParam.Status? = nil
        ) {
            self.tools = tools
            self.agent = agent
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchOutput
        }

        private init(
            type: OpenAI.BetaToolSearchOutputItemParam.TypeValue,
            tools: [OpenAI.BetaToolSearchOutputTool],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            callId: String?,
            execution: OpenAI.BetaToolSearchOutputItemParam.Execution?,
            status: OpenAI.BetaToolSearchOutputItemParam.Status?
        ) {
            self.type = type
            self.tools = tools
            self.agent = agent
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension OpenAI.BetaToolSearchOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolSearchOutputItemParam.Execution {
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

extension OpenAI.BetaToolSearchOutputItemParam.Status {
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

extension OpenAI.BetaToolSearchOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}

extension OpenAI.BetaToolSearchOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenAI.BetaToolSearchOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
