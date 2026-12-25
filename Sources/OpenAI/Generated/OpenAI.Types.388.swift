public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallOutputItemParam.Status
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var output: String?

        public init(
            type: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutputItemParam.Status,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            output: String? = nil
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.agent = agent
            self.id = id
            self.caller = caller
            self.output = output
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallOutputItemParam {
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
    public struct BetaMCPApprovalResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var approvalRequestId: String
        public var approve: Bool
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var reason: String?

        public init(type: String, approvalRequestId: String, approve: Bool, agent: OpenAI.BetaAgentTag? = nil, id: String? = nil, reason: String? = nil) {
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.agent = agent
            self.id = id
            self.reason = reason
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAgentTag: Hashable, Sendable, JSON.Coded {
        public var agentName: String

        public init(agentName: String) {
            self.agentName = agentName
        }
    }
}
