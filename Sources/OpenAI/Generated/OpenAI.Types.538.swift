public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var parameters: JSON
        public var deferLoading: Bool
        public var async: Bool?

        public init(type: String, name: String, description: String, parameters: JSON, deferLoading: Bool, async: Bool? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.deferLoading = deferLoading
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var enabled: Bool

        public init(type: String, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceMcp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var transport: OpenAI.McpTransportResource
        public var requestMetadata: JSON
        public var required: Bool
        public var connectionOrigin: OpenAI.AgentToolResourceMcp.ConnectionOrigin
        public var credentialId: String?
        public var allowedTools: [String]?

        public init(
            type: String,
            serverLabel: String,
            transport: OpenAI.McpTransportResource,
            requestMetadata: JSON,
            required: Bool,
            connectionOrigin: OpenAI.AgentToolResourceMcp.ConnectionOrigin,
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

extension OpenAI.AgentToolResourceMcp {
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
