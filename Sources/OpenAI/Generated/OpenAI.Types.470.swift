public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceMcp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var transport: OpenAI.PersistedMcpTransportResource
        public var requestMetadata: JSON
        public var required: Bool
        public var connectionOrigin: OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin
        public var credentialId: String?
        public var allowedTools: [String]?

        public init(
            type: String,
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportResource,
            requestMetadata: JSON,
            required: Bool,
            connectionOrigin: OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin,
            credentialId: String? = nil,
            allowedTools: [String]? = nil
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.transport = transport
            self.requestMetadata = requestMetadata
            self.required = required
            self.connectionOrigin = connectionOrigin
            self.credentialId = credentialId
            self.allowedTools = allowedTools
        }
    }
}

extension OpenAI.PersistedAgentToolResourceMcp {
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
