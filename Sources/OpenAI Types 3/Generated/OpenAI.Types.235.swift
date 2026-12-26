public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum PersistedMcpTransportConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case persistedMcpTransportConfigParamHttp(OpenAI.PersistedMcpTransportConfigParamHttp)
        indirect case persistedMcpTransportConfigParamStdio(OpenAI.PersistedMcpTransportConfigParamStdio)
        case other(JSON)
    }
}

extension OpenAI.PersistedMcpTransportConfigParam {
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
