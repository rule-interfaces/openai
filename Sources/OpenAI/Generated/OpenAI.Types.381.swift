public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var action: OpenAI.BetaMultiAgentCallItemParam.Action
        public var arguments: String
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(callId: String, type: String, action: OpenAI.BetaMultiAgentCallItemParam.Action, arguments: String, agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.callId = callId
            self.type = type
            self.action = action
            self.arguments = arguments
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaMultiAgentCallItemParam {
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
    public struct BetaMultiAgentCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var action: OpenAI.BetaMultiAgentCallOutputItemParam.Action
        public var output: [OpenAI.BetaOutputTextContentParam]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(
            callId: String,
            type: String,
            action: OpenAI.BetaMultiAgentCallOutputItemParam.Action,
            output: [OpenAI.BetaOutputTextContentParam],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil
        ) {
            self.callId = callId
            self.type = type
            self.action = action
            self.output = output
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaMultiAgentCallOutputItemParam {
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
