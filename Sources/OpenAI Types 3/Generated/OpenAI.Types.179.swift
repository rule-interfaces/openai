public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamWebSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamWebSearch.TypeValue
        public var mode: OpenAI.PersistedAgentToolConfigParamWebSearch.Mode?
        public var contextSize: OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize?
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationParam?

        public init(
            mode: OpenAI.PersistedAgentToolConfigParamWebSearch.Mode? = nil,
            contextSize: OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize? = nil,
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
            type: OpenAI.PersistedAgentToolConfigParamWebSearch.TypeValue,
            mode: OpenAI.PersistedAgentToolConfigParamWebSearch.Mode?,
            contextSize: OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize?,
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

extension OpenAI.PersistedAgentToolConfigParamWebSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamWebSearch.Mode {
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

extension OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize {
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

extension OpenAI.PersistedAgentToolConfigParamWebSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenAI.PersistedAgentToolConfigParamWebSearch {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case cached
        case live
        case other(String)
    }
}

extension OpenAI.PersistedAgentToolConfigParamWebSearch {
    public enum ContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
