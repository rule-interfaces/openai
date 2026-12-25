public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var action: OpenAI.BetaMultiAgentCall.Action
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, action: OpenAI.BetaMultiAgentCall.Action, arguments: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.arguments = arguments
            self.agent = agent
        }
    }
}

extension OpenAI.BetaMultiAgentCall {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case spawnAgent
        case interruptAgent
        case listAgents
        case sendMessage
        case followupTask
        case waitAgent
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var action: OpenAI.BetaMultiAgentCallOutput.Action
        public var output: [OpenAI.BetaOutputTextContent]
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, action: OpenAI.BetaMultiAgentCallOutput.Action, output: [OpenAI.BetaOutputTextContent], agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.output = output
            self.agent = agent
        }
    }
}

extension OpenAI.BetaMultiAgentCallOutput {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case spawnAgent
        case interruptAgent
        case listAgents
        case sendMessage
        case followupTask
        case waitAgent
        case other(String)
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
        public var rawValue: String {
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
}
