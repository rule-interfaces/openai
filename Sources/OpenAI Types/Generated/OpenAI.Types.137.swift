public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ConfigurationToolUpdate: Hashable, Sendable, JSON.Coded {
        indirect case replaceToolUpdateParam(OpenAI.ReplaceToolUpdateParam)
        indirect case incrementalToolUpdateParam(OpenAI.IncrementalToolUpdateParam)
        case other(JSON)
    }
}

extension OpenAI.ConfigurationToolUpdate {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["replace"]) { return .replaceToolUpdateParam(try OpenAI.ReplaceToolUpdateParam.coder.parse(json: json)) }
                if json.isObject { return .incrementalToolUpdateParam(try OpenAI.IncrementalToolUpdateParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .replaceToolUpdateParam(let value): try OpenAI.ReplaceToolUpdateParam.coder.json(value)
                case .incrementalToolUpdateParam(let value): try OpenAI.IncrementalToolUpdateParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
