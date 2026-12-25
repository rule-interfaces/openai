public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactionTriggerItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(type: String, agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.type = type
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaItemReferenceParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var agent: OpenAI.BetaAgentTagParam?
        public var type: String?

        public init(id: String, agent: OpenAI.BetaAgentTagParam? = nil, type: String? = nil) {
            self.id = id
            self.agent = agent
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var callId: String
        public var code: String
        public var fingerprint: String
        public var agent: OpenAI.BetaAgentTagParam?

        public init(id: String, type: String, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTagParam? = nil) {
            self.id = id
            self.type = type
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var callId: String
        public var result: String
        public var status: OpenAI.BetaProgramOutputItemParam.Status
        public var agent: OpenAI.BetaAgentTagParam?

        public init(id: String, type: String, callId: String, result: String, status: OpenAI.BetaProgramOutputItemParam.Status, agent: OpenAI.BetaAgentTagParam? = nil) {
            self.id = id
            self.type = type
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgramOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAgentTagParam: Hashable, Sendable, JSON.Coded {
        public var agentName: String

        public init(agentName: String) {
            self.agentName = agentName
        }
    }
}
