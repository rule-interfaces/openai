public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgram: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var code: String
        public var fingerprint: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var result: String
        public var status: OpenAI.BetaProgramOutput.Status
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, result: String, status: OpenAI.BetaProgramOutput.Status, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgramOutput {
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
    public struct BetaFunctionToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var status: OpenAI.BetaFunctionToolCall.Status?
        public var async: Bool?

        public init(
            type: String,
            callId: String,
            name: String,
            arguments: String,
            agent: OpenAI.BetaAgentTag? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            status: OpenAI.BetaFunctionToolCall.Status? = nil,
            async: Bool? = nil
        ) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.agent = agent
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.status = status
            self.async = async
        }
    }
}

extension OpenAI.BetaFunctionToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
