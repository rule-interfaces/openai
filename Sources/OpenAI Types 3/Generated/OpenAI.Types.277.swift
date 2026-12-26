public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceWebSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceWebSearch.TypeValue
        public var mode: OpenAI.AgentToolResourceWebSearch.Mode
        public var contextSize: OpenAI.AgentToolResourceWebSearch.ContextSize
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationResource?

        public init(
            mode: OpenAI.AgentToolResourceWebSearch.Mode,
            contextSize: OpenAI.AgentToolResourceWebSearch.ContextSize,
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
            type: OpenAI.AgentToolResourceWebSearch.TypeValue,
            mode: OpenAI.AgentToolResourceWebSearch.Mode,
            contextSize: OpenAI.AgentToolResourceWebSearch.ContextSize,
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

extension OpenAI.AgentToolResourceWebSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceWebSearch.Mode {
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

extension OpenAI.AgentToolResourceWebSearch.ContextSize {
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

extension OpenAI.AgentToolResourceWebSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension OpenAI.AgentToolResourceWebSearch {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case cached
        case live
        case other(String)
    }
}

extension OpenAI.AgentToolResourceWebSearch {
    public enum ContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
