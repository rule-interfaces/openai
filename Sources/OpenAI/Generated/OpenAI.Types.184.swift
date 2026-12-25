public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchTool: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.WebSearchTool.TypeValue
        public var externalWebAccess: Bool?
        public var filters: OpenAI.WebSearchTool.Filters?
        public var userLocation: OpenAI.WebSearchTool.UserLocation?
        public var searchContextSize: OpenAI.WebSearchTool.SearchContextSize?
        public var searchContentTypes: [OpenAI.WebSearchTool.SearchContentTypes]?
        public var imageSettings: OpenAI.WebSearchImageSettingsParam?

        public init(
            type: OpenAI.WebSearchTool.TypeValue,
            externalWebAccess: Bool? = nil,
            filters: OpenAI.WebSearchTool.Filters? = nil,
            userLocation: OpenAI.WebSearchTool.UserLocation? = nil,
            searchContextSize: OpenAI.WebSearchTool.SearchContextSize? = nil,
            searchContentTypes: [OpenAI.WebSearchTool.SearchContentTypes]? = nil,
            imageSettings: OpenAI.WebSearchImageSettingsParam? = nil
        ) {
            self.type = type
            self.externalWebAccess = externalWebAccess
            self.filters = filters
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
            self.searchContentTypes = searchContentTypes
            self.imageSettings = imageSettings
        }
    }
}

extension OpenAI.WebSearchTool {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case webSearch
        case webSearch20250826
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "web_search": .webSearch
                case "web_search_2025_08_26": .webSearch20250826
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .webSearch: "web_search"
            case .webSearch20250826: "web_search_2025_08_26"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.WebSearchTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var allowedDomains: [String]?

        public init(allowedDomains: [String]? = nil) {
            self.allowedDomains = allowedDomains
        }
    }
}

extension OpenAI.WebSearchTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserLocation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(type: String? = nil, country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI.WebSearchTool {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.WebSearchTool {
    public enum SearchContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case text
        case image
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "text": .text
                case "image": .image
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .text: "text"
            case .image: "image"
            case .other(let value): value
            }
        }
    }
}
