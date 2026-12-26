public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApproximateLocation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApproximateLocation.TypeValue
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
            self.type = .approximate
        }

        private init(type: OpenAI.BetaApproximateLocation.TypeValue, country: String?, region: String?, city: String?, timezone: String?) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI.BetaApproximateLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApproximateLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}
