import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ChatSessionResource.Object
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
            self.expiresAt = expiresAt
            self.clientSecret = clientSecret
            self.workflow = workflow
            self.user = user
            self.rateLimits = rateLimits
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.status = status
            self.chatkitConfiguration = chatkitConfiguration
            self.object = .chatkitSession
        }

        private init(
            id: String,
            object: OpenAI.ChatSessionResource.Object,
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

extension OpenAI.ChatSessionResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ChatSessionResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension OpenAI.ChatSessionResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitSession = "chatkit.session"
    }
}

extension OpenAI.ChatSessionResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case other(String)
    }
}
