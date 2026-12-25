public import JSON
public import JSON_Macros

extension OpenAI {
    public enum QuestionParam: Hashable, Sendable, JSON.Coded {
        indirect case questionParamPredicate(OpenAI.QuestionParamPredicate)
        indirect case questionParamChoice(OpenAI.QuestionParamChoice)
        indirect case questionParamScore(OpenAI.QuestionParamScore)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("choice") { return .questionParamChoice(try OpenAI.QuestionParamChoice.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("score") { return .questionParamScore(try OpenAI.QuestionParamScore.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("predicate") { return .questionParamPredicate(try OpenAI.QuestionParamPredicate.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .questionParamPredicate(let value): try OpenAI.QuestionParamPredicate.coder.json(value)
                    case .questionParamChoice(let value): try OpenAI.QuestionParamChoice.coder.json(value)
                    case .questionParamScore(let value): try OpenAI.QuestionParamScore.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionResponse: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var answers: [OpenAI.AnswerResource]
        public var usage: OpenAI.ResponseUsageResource

        public init(model: String, answers: [OpenAI.AnswerResource], usage: OpenAI.ResponseUsageResource) {
            self.model = model
            self.answers = answers
            self.usage = usage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var automationId: String
        public var createdAt: Int64
        public var source: OpenAI.AutomationInvocationSourceResource
        public var status: OpenAI.AutomationInvocationResource.Status
        public var scheduledAt: Int64?
        public var sessionId: String?
        public var skipReason: String?
        public var error: OpenAI.AutomationInvocationErrorResource?

        public init(
            id: String,
            object: String,
            automationId: String,
            createdAt: Int64,
            source: OpenAI.AutomationInvocationSourceResource,
            status: OpenAI.AutomationInvocationResource.Status,
            scheduledAt: Int64? = nil,
            sessionId: String? = nil,
            skipReason: String? = nil,
            error: OpenAI.AutomationInvocationErrorResource? = nil
        ) {
            self.id = id
            self.object = object
            self.automationId = automationId
            self.createdAt = createdAt
            self.source = source
            self.status = status
            self.scheduledAt = scheduledAt
            self.sessionId = sessionId
            self.skipReason = skipReason
            self.error = error
        }
    }
}

extension OpenAI.AutomationInvocationResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case queued
        case completed
        case failed
        case skipped
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "queued": .queued
                case "completed": .completed
                case "failed": .failed
                case "skipped": .skipped
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .queued: "queued"
            case .completed: "completed"
            case .failed: "failed"
            case .skipped: "skipped"
            case .other(let value): value
            }
        }
    }
}
