public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceWebSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: OpenAI.PersistedAgentToolResourceWebSearch.Mode
        public var contextSize: OpenAI.PersistedAgentToolResourceWebSearch.ContextSize
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationResource?

        public init(
            type: String,
            mode: OpenAI.PersistedAgentToolResourceWebSearch.Mode,
            contextSize: OpenAI.PersistedAgentToolResourceWebSearch.ContextSize,
            allowedDomains: [String]? = nil,
            location: OpenAI.WebSearchLocationResource? = nil
        ) {
            self.type = type
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
        }
    }
}

extension OpenAI.PersistedAgentToolResourceWebSearch {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case disabled
        case cached
        case live
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "disabled": .disabled
                case "cached": .cached
                case "live": .live
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .disabled: "disabled"
            case .cached: "cached"
            case .live: "live"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.PersistedAgentToolResourceWebSearch {
    public enum ContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceComputerUse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var includeScreenshots: Bool

        public init(type: String, includeScreenshots: Bool) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}
