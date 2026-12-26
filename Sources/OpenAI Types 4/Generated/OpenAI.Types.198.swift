public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamMcp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamMcp.TypeValue
        public var serverLabel: String
        public var transport: OpenAI.McpTransportConfigParam
        public var credentialId: String?
        public var requestMetadata: JSON?
        public var allowedTools: [String]?
        public var required: Bool?
        public var connectionOrigin: OpenAI.AgentToolConfigParamMcp.ConnectionOrigin?

        public init(
            serverLabel: String,
            transport: OpenAI.McpTransportConfigParam,
            credentialId: String? = nil,
            requestMetadata: JSON? = nil,
            allowedTools: [String]? = nil,
            required: Bool? = nil,
            connectionOrigin: OpenAI.AgentToolConfigParamMcp.ConnectionOrigin? = nil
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
            type: OpenAI.AgentToolConfigParamMcp.TypeValue,
            serverLabel: String,
            transport: OpenAI.McpTransportConfigParam,
            credentialId: String?,
            requestMetadata: JSON?,
            allowedTools: [String]?,
            required: Bool?,
            connectionOrigin: OpenAI.AgentToolConfigParamMcp.ConnectionOrigin?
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

extension OpenAI.AgentToolConfigParamMcp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamMcp.ConnectionOrigin {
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

extension OpenAI.AgentToolConfigParamMcp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.AgentToolConfigParamMcp {
    public enum ConnectionOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case environment
        case other(String)
    }
}
