public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var parameters: JSON
        public var deferLoading: Bool?
        public var async: Bool?

        public init(type: String, name: String, description: String, parameters: JSON, deferLoading: Bool? = nil, async: Bool? = nil) {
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
    public struct AgentToolConfigParamToolSearch: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var enabled: Bool?

        public init(type: String, enabled: Bool? = nil) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamMcp: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var transport: OpenAI.McpTransportConfigParam
        public var credentialId: String?
        public var requestMetadata: JSON?
        public var allowedTools: [String]?
        public var required: Bool?
        public var connectionOrigin: OpenAI.AgentToolConfigParamMcp.ConnectionOrigin?

        public init(
            type: String,
            serverLabel: String,
            transport: OpenAI.McpTransportConfigParam,
            credentialId: String? = nil,
            requestMetadata: JSON? = nil,
            allowedTools: [String]? = nil,
            required: Bool? = nil,
            connectionOrigin: OpenAI.AgentToolConfigParamMcp.ConnectionOrigin? = nil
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

extension OpenAI.AgentToolConfigParamMcp {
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
