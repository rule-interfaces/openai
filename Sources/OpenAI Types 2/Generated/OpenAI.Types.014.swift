public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchLocation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.ResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
