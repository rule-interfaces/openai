public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveApiKeyExpiryLimit: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var source: OpenAI.EffectiveApiKeyExpiryLimit.Source

        public init(value: Int64, source: OpenAI.EffectiveApiKeyExpiryLimit.Source) {
            self.value = value
            self.source = source
        }
    }
}

extension OpenAI.EffectiveApiKeyExpiryLimit {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case organization
        case project
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "organization": .organization
                case "project": .project
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .organization: "organization"
            case .project: "project"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertDimensions: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var model: String?
        public var serviceTier: String?
        public var observabilityTag: String?
        public var httpStatus: Int64?

        public init(projectId: String? = nil, model: String? = nil, serviceTier: String? = nil, observabilityTag: String? = nil, httpStatus: Int64? = nil) {
            self.projectId = projectId
            self.model = model
            self.serviceTier = serviceTier
            self.observabilityTag = observabilityTag
            self.httpStatus = httpStatus
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertWindow: Hashable, Sendable, JSON.Coded {
        public var startedAt: Int64
        public var endedAt: Int64

        public init(startedAt: Int64, endedAt: Int64) {
            self.startedAt = startedAt
            self.endedAt = endedAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateMeasurement: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Double
        public var threshold: Double
        public var requestCount: Int64
        public var errorCount: Int64

        public init(type: String, value: Double, threshold: Double, requestCount: Int64, errorCount: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.requestCount = requestCount
            self.errorCount = errorCount
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheHitRateMeasurement: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Double
        public var threshold: Double
        public var inputTokenCount: Int64
        public var cachedInputTokenCount: Int64

        public init(type: String, value: Double, threshold: Double, inputTokenCount: Int64, cachedInputTokenCount: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.inputTokenCount = inputTokenCount
            self.cachedInputTokenCount = cachedInputTokenCount
        }
    }
}
