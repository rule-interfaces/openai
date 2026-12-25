public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchPreviewTool: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.WebSearchPreviewTool.TypeValue
        public var userLocation: OpenAI.ApproximateLocation?
        public var searchContextSize: OpenAI.WebSearchPreviewTool.SearchContextSize?
        public var searchContentTypes: [OpenAI.WebSearchPreviewTool.SearchContentTypes]?

        public init(
            type: OpenAI.WebSearchPreviewTool.TypeValue,
            userLocation: OpenAI.ApproximateLocation? = nil,
            searchContextSize: OpenAI.WebSearchPreviewTool.SearchContextSize? = nil,
            searchContentTypes: [OpenAI.WebSearchPreviewTool.SearchContentTypes]? = nil
        ) {
            self.type = type
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
            self.searchContentTypes = searchContentTypes
        }
    }
}

extension OpenAI.WebSearchPreviewTool {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case webSearchPreview
        case webSearchPreview20250311
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "web_search_preview": .webSearchPreview
                case "web_search_preview_2025_03_11": .webSearchPreview20250311
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .webSearchPreview: "web_search_preview"
            case .webSearchPreview20250311: "web_search_preview_2025_03_11"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.WebSearchPreviewTool {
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

extension OpenAI.WebSearchPreviewTool {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedCallers: [OpenAI.ApplyPatchToolParam.AllowedCallers]?

        public init(type: String, allowedCallers: [OpenAI.ApplyPatchToolParam.AllowedCallers]? = nil) {
            self.type = type
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.ApplyPatchToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}
