public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallOutput.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var output: String?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutput.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            output: String? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.agent = agent
            self.caller = caller
            self.output = output
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPListTools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var tools: [OpenAI.BetaMCPListToolsTool]
        public var agent: OpenAI.BetaAgentTag?
        public var error: String?

        public init(type: String, id: String, serverLabel: String, tools: [OpenAI.BetaMCPListToolsTool], agent: OpenAI.BetaAgentTag? = nil, error: String? = nil) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.agent = agent
            self.error = error
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPApprovalRequest: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, serverLabel: String, name: String, arguments: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.agent = agent
        }
    }
}
