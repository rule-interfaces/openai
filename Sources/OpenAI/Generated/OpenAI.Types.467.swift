public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceSelfHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var remoteUrl: String
        public var id: String
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]

        public init(type: String, remoteUrl: String, id: String, workspaceDirectory: String, capabilityDirectories: [String]) {
            self.type = type
            self.remoteUrl = remoteUrl
            self.id = id
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatParamText: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatParamJsonSchema: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var schema: JSON

        public init(type: String, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension OpenAI {
    public enum PersistedMcpTransportConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case persistedMcpTransportConfigParamHttp(OpenAI.PersistedMcpTransportConfigParamHttp)
        indirect case persistedMcpTransportConfigParamStdio(OpenAI.PersistedMcpTransportConfigParamStdio)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("stdio") { return .persistedMcpTransportConfigParamStdio(try OpenAI.PersistedMcpTransportConfigParamStdio.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http") { return .persistedMcpTransportConfigParamHttp(try OpenAI.PersistedMcpTransportConfigParamHttp.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .persistedMcpTransportConfigParamHttp(let value): try OpenAI.PersistedMcpTransportConfigParamHttp.coder.json(value)
                    case .persistedMcpTransportConfigParamStdio(let value): try OpenAI.PersistedMcpTransportConfigParamStdio.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
