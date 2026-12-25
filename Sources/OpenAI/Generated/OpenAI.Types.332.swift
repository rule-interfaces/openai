public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApproximateLocation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(type: String, country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPersistentReasoningParam: Hashable, Sendable, JSON.Coded {
        public var deadline: String

        public init(deadline: String) {
            self.deadline = deadline
        }
    }
}
