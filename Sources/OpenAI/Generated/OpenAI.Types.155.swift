public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomeEvaluationListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OutcomeEvaluationResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.OutcomeEvaluationResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomeEvaluationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var sessionId: String
        public var outcomeId: String
        public var turnId: String
        public var iteration: Int64
        public var status: OpenAI.OutcomeEvaluationResource.Status
        public var usage: OpenAI.TokenUsageResource?
        public var verdict: OpenAI.OutcomeEvaluationResource.Verdict?
        public var feedback: String?
        public var error: OpenAI.EvaluationErrorResource?

        public init(
            id: String,
            sessionId: String,
            outcomeId: String,
            turnId: String,
            iteration: Int64,
            status: OpenAI.OutcomeEvaluationResource.Status,
            usage: OpenAI.TokenUsageResource? = nil,
            verdict: OpenAI.OutcomeEvaluationResource.Verdict? = nil,
            feedback: String? = nil,
            error: OpenAI.EvaluationErrorResource? = nil
        ) {
            self.id = id
            self.sessionId = sessionId
            self.outcomeId = outcomeId
            self.turnId = turnId
            self.iteration = iteration
            self.status = status
            self.usage = usage
            self.verdict = verdict
            self.feedback = feedback
            self.error = error
        }
    }
}

extension OpenAI.OutcomeEvaluationResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case queued
        case inProgress
        case completed
        case interrupted
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "queued": .queued
                case "in_progress": .inProgress
                case "completed": .completed
                case "interrupted": .interrupted
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .queued: "queued"
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .interrupted: "interrupted"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.OutcomeEvaluationResource {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pass
        case needsRevision
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pass": .pass
                case "needs_revision": .needsRevision
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pass: "pass"
            case .needsRevision: "needs_revision"
            case .other(let value): value
            }
        }
    }
}
