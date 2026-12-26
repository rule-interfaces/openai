public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum PersistedMcpTransportResource: Hashable, Sendable, JSON.Coded {
        indirect case persistedMcpTransportResourceHttp(OpenAI.PersistedMcpTransportResourceHttp)
        indirect case persistedMcpTransportResourceStdio(OpenAI.PersistedMcpTransportResourceStdio)
        case other(JSON)
    }
}

extension OpenAI.PersistedMcpTransportResource {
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
