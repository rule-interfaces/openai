import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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

extension OpenAI.WebSearchTool.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web_search": .webSearch
            case "web_search_2025_08_26": .webSearch20250826
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .webSearch: "web_search"
        case .webSearch20250826: "web_search_2025_08_26"
        case .other(let value): value
        }
    }
}

extension OpenAI.WebSearchTool.UserLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchTool.UserLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}

extension OpenAI.WebSearchTool.SearchContextSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAI.WebSearchTool.SearchContentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.WebSearchTool {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webSearch
        case webSearch20250826
        case other(String)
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
        @Absent(OpenAI.WebSearchTool.UserLocation.TypeValue.approximate)
        public let type: OpenAI.WebSearchTool.UserLocation.TypeValue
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

        private init(type: OpenAI.WebSearchTool.UserLocation.TypeValue, country: String?, region: String?, city: String?, timezone: String?) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI.WebSearchTool {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension OpenAI.WebSearchTool {
    public enum SearchContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}
