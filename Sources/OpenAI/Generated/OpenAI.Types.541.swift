public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupCommandResource: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var cwd: String?

        public init(command: String, cwd: String? = nil) {
            self.command = command
            self.cwd = cwd
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatResourceText: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatResourceJsonSchema: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var schema: JSON

        public init(type: String, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension OpenAI {
    public enum PersistedMcpTransportResource: Hashable, Sendable, JSON.Coded {
        indirect case persistedMcpTransportResourceHttp(OpenAI.PersistedMcpTransportResourceHttp)
        indirect case persistedMcpTransportResourceStdio(OpenAI.PersistedMcpTransportResourceStdio)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("stdio") { return .persistedMcpTransportResourceStdio(try OpenAI.PersistedMcpTransportResourceStdio.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http") { return .persistedMcpTransportResourceHttp(try OpenAI.PersistedMcpTransportResourceHttp.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .persistedMcpTransportResourceHttp(let value): try OpenAI.PersistedMcpTransportResourceHttp.coder.json(value)
                    case .persistedMcpTransportResourceStdio(let value): try OpenAI.PersistedMcpTransportResourceStdio.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchLocationResource: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}
