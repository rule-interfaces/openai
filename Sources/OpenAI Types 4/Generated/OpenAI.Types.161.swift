public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMultiAgentCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaMultiAgentCallOutputItemParam.TypeValue
        public var action: OpenAI.BetaMultiAgentCallOutputItemParam.Action
        public var output: [OpenAI.BetaOutputTextContentParam]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(callId: String, action: OpenAI.BetaMultiAgentCallOutputItemParam.Action, output: [OpenAI.BetaOutputTextContentParam], agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.callId = callId
            self.action = action
            self.output = output
            self.agent = agent
            self.id = id
            self.type = .multiAgentCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.BetaMultiAgentCallOutputItemParam.TypeValue,
            action: OpenAI.BetaMultiAgentCallOutputItemParam.Action,
            output: [OpenAI.BetaOutputTextContentParam],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?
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

extension OpenAI.BetaMultiAgentCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMultiAgentCallOutputItemParam.Action {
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

extension OpenAI.BetaMultiAgentCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiAgentCallOutput = "multi_agent_call_output"
    }
}

extension OpenAI.BetaMultiAgentCallOutputItemParam {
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
