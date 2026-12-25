public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionResource: Hashable, Sendable, JSON.Coded {
        public var spendControl: OpenAI.SessionBudgetControlResource
        public var metadata: [String: String]
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var lastActiveAt: Int64
        public var status: OpenAI.SessionResource.Status
        public var requiredActions: [OpenAI.SessionRequiredActionResource]
        public var agent: OpenAI.SessionAgentResource
        public var environment: OpenAI.EnvironmentResource
        public var vaultIds: [String]
        public var outcome: OpenAI.SessionOutcomeResource?
        public var accessPrograms: OpenAI.AccessProgramsResource?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsResource?
        public var review: OpenAI.SessionResource.Review?
        public var expiresAfter: OpenAI.SessionExpirationResource?
        public var error: String?
        public var usage: OpenAI.TokenUsageResource?

        public init(
            spendControl: OpenAI.SessionBudgetControlResource,
            metadata: [String: String],
            id: String,
            object: String,
            createdAt: Int64,
            lastActiveAt: Int64,
            status: OpenAI.SessionResource.Status,
            requiredActions: [OpenAI.SessionRequiredActionResource],
            agent: OpenAI.SessionAgentResource,
            environment: OpenAI.EnvironmentResource,
            vaultIds: [String],
            outcome: OpenAI.SessionOutcomeResource? = nil,
            accessPrograms: OpenAI.AccessProgramsResource? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsResource? = nil,
            review: OpenAI.SessionResource.Review? = nil,
            expiresAfter: OpenAI.SessionExpirationResource? = nil,
            error: String? = nil,
            usage: OpenAI.TokenUsageResource? = nil
        ) {
            self.spendControl = spendControl
            self.metadata = metadata
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.lastActiveAt = lastActiveAt
            self.status = status
            self.requiredActions = requiredActions
            self.agent = agent
            self.environment = environment
            self.vaultIds = vaultIds
            self.outcome = outcome
            self.accessPrograms = accessPrograms
            self.promptCacheOptions = promptCacheOptions
            self.review = review
            self.expiresAfter = expiresAfter
            self.error = error
            self.usage = usage
        }
    }
}

extension OpenAI.SessionResource {
    public enum Review: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case autoReview
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto_review": .autoReview
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .autoReview: "auto_review"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.SessionResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case idle
        case inProgress
        case requiresAction
        case failed
        case budgetReached
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "idle": .idle
                case "in_progress": .inProgress
                case "requires_action": .requiresAction
                case "failed": .failed
                case "budget_reached": .budgetReached
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .idle: "idle"
            case .inProgress: "in_progress"
            case .requiresAction: "requires_action"
            case .failed: "failed"
            case .budgetReached: "budget_reached"
            case .other(let value): value
            }
        }
    }
}
