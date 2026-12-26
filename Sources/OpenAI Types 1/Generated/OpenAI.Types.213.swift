public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproximateLocation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApproximateLocation.TypeValue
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

        private init(type: OpenAI.ApproximateLocation.TypeValue, country: String?, region: String?, city: String?, timezone: String?) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI.ApproximateLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApproximateLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}
