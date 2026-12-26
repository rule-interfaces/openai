public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceMcp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceMcp.TypeValue
        public var serverLabel: String
        public var transport: OpenAI.PersistedMcpTransportResource
        public var requestMetadata: JSON
        public var required: Bool
        public var connectionOrigin: OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin
        public var credentialId: String?
        public var allowedTools: [String]?

        public init(
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportResource,
            requestMetadata: JSON,
            required: Bool,
            connectionOrigin: OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin,
            credentialId: String? = nil,
            allowedTools: [String]? = nil
        ) {
            self.serverLabel = serverLabel
            self.transport = transport
            self.requestMetadata = requestMetadata
            self.required = required
            self.connectionOrigin = connectionOrigin
            self.credentialId = credentialId
            self.allowedTools = allowedTools
            self.type = .mcp
        }

        private init(
            type: OpenAI.PersistedAgentToolResourceMcp.TypeValue,
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportResource,
            requestMetadata: JSON,
            required: Bool,
            connectionOrigin: OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin,
            credentialId: String?,
            allowedTools: [String]?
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

extension OpenAI.PersistedAgentToolResourceMcp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceMcp.ConnectionOrigin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "service": .service
            case "environment": .environment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .service: "service"
        case .environment: "environment"
        case .other(let value): value
        }
    }
}

extension OpenAI.PersistedAgentToolResourceMcp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.PersistedAgentToolResourceMcp {
    public enum ConnectionOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case environment
        case other(String)
    }
}
