public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceWebSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceWebSearch.TypeValue
        public var mode: OpenAI.PersistedAgentToolResourceWebSearch.Mode
        public var contextSize: OpenAI.PersistedAgentToolResourceWebSearch.ContextSize
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationResource?

        public init(
            mode: OpenAI.PersistedAgentToolResourceWebSearch.Mode,
            contextSize: OpenAI.PersistedAgentToolResourceWebSearch.ContextSize,
            allowedDomains: [String]? = nil,
            location: OpenAI.WebSearchLocationResource? = nil
        ) {
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
            self.type = .webSearch
        }

        private init(
            type: OpenAI.PersistedAgentToolResourceWebSearch.TypeValue,
            mode: OpenAI.PersistedAgentToolResourceWebSearch.Mode,
            contextSize: OpenAI.PersistedAgentToolResourceWebSearch.ContextSize,
            allowedDomains: [String]?,
            location: OpenAI.WebSearchLocationResource?
        ) {
            self.type = type
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
        }
    }
}

extension OpenAI.PersistedAgentToolResourceWebSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceWebSearch.Mode {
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

extension OpenAI.PersistedAgentToolResourceWebSearch.ContextSize {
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

extension OpenAI.PersistedAgentToolResourceWebSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenAI.PersistedAgentToolResourceWebSearch {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case cached
        case live
        case other(String)
    }
}

extension OpenAI.PersistedAgentToolResourceWebSearch {
    public enum ContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
