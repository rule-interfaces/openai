public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamMcp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var transport: OpenAI.PersistedMcpTransportConfigParam
        public var credentialId: String?
        public var requestMetadata: JSON?
        public var allowedTools: [String]?
        public var required: Bool?
        public var connectionOrigin: OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin?

        public init(
            type: String,
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportConfigParam,
            credentialId: String? = nil,
            requestMetadata: JSON? = nil,
            allowedTools: [String]? = nil,
            required: Bool? = nil,
            connectionOrigin: OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin? = nil
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.transport = transport
            self.credentialId = credentialId
            self.requestMetadata = requestMetadata
            self.allowedTools = allowedTools
            self.required = required
            self.connectionOrigin = connectionOrigin
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamMcp {
    public enum ConnectionOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case service
        case environment
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "service": .service
                case "environment": .environment
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .service: "service"
            case .environment: "environment"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamWebSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: OpenAI.PersistedAgentToolConfigParamWebSearch.Mode?
        public var contextSize: OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize?
        public var allowedDomains: [String]?
        public var location: OpenAI.WebSearchLocationParam?

        public init(
            type: String,
            mode: OpenAI.PersistedAgentToolConfigParamWebSearch.Mode? = nil,
            contextSize: OpenAI.PersistedAgentToolConfigParamWebSearch.ContextSize? = nil,
            allowedDomains: [String]? = nil,
            location: OpenAI.WebSearchLocationParam? = nil
        ) {
            self.type = type
            self.mode = mode
            self.contextSize = contextSize
            self.allowedDomains = allowedDomains
            self.location = location
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamWebSearch {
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

extension OpenAI.PersistedAgentToolConfigParamWebSearch {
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
