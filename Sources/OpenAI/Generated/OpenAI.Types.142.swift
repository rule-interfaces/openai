import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var expiresAt: Int64
        public var clientSecret: String
        public var workflow: OpenAI.ChatkitWorkflow
        public var user: String
        public var rateLimits: OpenAI.ChatSessionRateLimits
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64
        public var status: OpenAI.ChatSessionResource.Status
        public var chatkitConfiguration: OpenAI.ChatSessionChatkitConfiguration

        public init(
            id: String,
            object: String,
            expiresAt: Int64,
            clientSecret: String,
            workflow: OpenAI.ChatkitWorkflow,
            user: String,
            rateLimits: OpenAI.ChatSessionRateLimits,
            maxRequestsPer1Minute: Int64,
            status: OpenAI.ChatSessionResource.Status,
            chatkitConfiguration: OpenAI.ChatSessionChatkitConfiguration
        ) {
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.clientSecret = clientSecret
            self.workflow = workflow
            self.user = user
            self.rateLimits = rateLimits
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.status = status
            self.chatkitConfiguration = chatkitConfiguration
        }
    }
}

extension OpenAI.ChatSessionResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case expired
        case cancelled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "expired": .expired
                case "cancelled": .cancelled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .expired: "expired"
            case .cancelled: "cancelled"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var stateVariables: [String: OpenAI.WorkflowParam.StateVariables]?
        public var tracing: OpenAI.WorkflowTracingParam?

        public init(id: String, version: String? = nil, stateVariables: [String: OpenAI.WorkflowParam.StateVariables]? = nil, tracing: OpenAI.WorkflowTracingParam? = nil) {
            self.id = id
            self.version = version
            self.stateVariables = stateVariables
            self.tracing = tracing
        }
    }
}

extension OpenAI.WorkflowParam {
    public enum StateVariables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber {
                        do throws(JSON.Error) { return .integer(try Int64.coder.parse(json: json)) } catch {}
                    }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
