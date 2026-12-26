public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamMcp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamMcp.TypeValue
        public var serverLabel: String
        public var transport: OpenAI.PersistedMcpTransportConfigParam
        public var credentialId: String?
        public var requestMetadata: JSON?
        public var allowedTools: [String]?
        public var required: Bool?
        public var connectionOrigin: OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin?

        public init(
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportConfigParam,
            credentialId: String? = nil,
            requestMetadata: JSON? = nil,
            allowedTools: [String]? = nil,
            required: Bool? = nil,
            connectionOrigin: OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin? = nil
        ) {
            self.serverLabel = serverLabel
            self.transport = transport
            self.credentialId = credentialId
            self.requestMetadata = requestMetadata
            self.allowedTools = allowedTools
            self.required = required
            self.connectionOrigin = connectionOrigin
            self.type = .mcp
        }

        private init(
            type: OpenAI.PersistedAgentToolConfigParamMcp.TypeValue,
            serverLabel: String,
            transport: OpenAI.PersistedMcpTransportConfigParam,
            credentialId: String?,
            requestMetadata: JSON?,
            allowedTools: [String]?,
            required: Bool?,
            connectionOrigin: OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin?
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

extension OpenAI.PersistedAgentToolConfigParamMcp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamMcp.ConnectionOrigin {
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

extension OpenAI.PersistedAgentToolConfigParamMcp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.PersistedAgentToolConfigParamMcp {
    public enum ConnectionOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case environment
        case other(String)
    }
}
