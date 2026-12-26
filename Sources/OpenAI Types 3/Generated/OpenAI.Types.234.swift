public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamWebSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamWebSearch.TypeValue
        public var mode: OpenAI.AgentToolConfigParamWebSearch.Mode?
        public var contextSize: OpenAI.AgentToolConfigParamWebSearch.ContextSize?
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationParam?

        public init(
            mode: OpenAI.AgentToolConfigParamWebSearch.Mode? = nil,
            contextSize: OpenAI.AgentToolConfigParamWebSearch.ContextSize? = nil,
            allowedDomains: [String]? = nil,
            location: OpenAI.WebSearchLocationParam? = nil
        ) {
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
            self.type = .webSearch
        }

        private init(
            type: OpenAI.AgentToolConfigParamWebSearch.TypeValue,
            mode: OpenAI.AgentToolConfigParamWebSearch.Mode?,
            contextSize: OpenAI.AgentToolConfigParamWebSearch.ContextSize?,
            allowedDomains: [String]?,
            location: OpenAI.WebSearchLocationParam?
        ) {
            self.type = type
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
        }
    }
}

extension OpenAI.AgentToolConfigParamWebSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamWebSearch.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "cached": .cached
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .cached: "cached"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension OpenAI.AgentToolConfigParamWebSearch.ContextSize {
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

extension OpenAI.AgentToolConfigParamWebSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenAI.AgentToolConfigParamWebSearch {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case cached
        case live
        case other(String)
    }
}

extension OpenAI.AgentToolConfigParamWebSearch {
    public enum ContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
