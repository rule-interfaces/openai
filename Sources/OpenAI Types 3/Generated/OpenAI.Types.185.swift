public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMultiAgentCall.TypeValue
        public var id: String
        public var callId: String
        public var action: OpenAI.BetaMultiAgentCall.Action
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, action: OpenAI.BetaMultiAgentCall.Action, arguments: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.action = action
            self.arguments = arguments
            self.agent = agent
            self.type = .multiAgentCall
        }

        private init(type: OpenAI.BetaMultiAgentCall.TypeValue, id: String, callId: String, action: OpenAI.BetaMultiAgentCall.Action, arguments: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.arguments = arguments
            self.agent = agent
        }
    }
}

extension OpenAI.BetaMultiAgentCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMultiAgentCall.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "spawn_agent": .spawnAgent
            case "interrupt_agent": .interruptAgent
            case "list_agents": .listAgents
            case "send_message": .sendMessage
            case "followup_task": .followupTask
            case "wait_agent": .waitAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spawnAgent: "spawn_agent"
        case .interruptAgent: "interrupt_agent"
        case .listAgents: "list_agents"
        case .sendMessage: "send_message"
        case .followupTask: "followup_task"
        case .waitAgent: "wait_agent"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaMultiAgentCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiAgentCall = "multi_agent_call"
    }
}

extension OpenAI.BetaMultiAgentCall {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spawnAgent
        case interruptAgent
        case listAgents
        case sendMessage
        case followupTask
        case waitAgent
        case other(String)
    }
}
