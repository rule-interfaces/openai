public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaConfigurationToolUpdate: Hashable, Sendable, JSON.Coded {
        indirect case betaReplaceToolUpdateParam(OpenAI.BetaReplaceToolUpdateParam)
        indirect case betaIncrementalToolUpdateParam(OpenAI.BetaIncrementalToolUpdateParam)
        case other(JSON)
    }
}

extension OpenAI.BetaConfigurationToolUpdate {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["replace"]) { return .betaReplaceToolUpdateParam(try OpenAI.BetaReplaceToolUpdateParam.coder.parse(json: json)) }
                if json.isObject { return .betaIncrementalToolUpdateParam(try OpenAI.BetaIncrementalToolUpdateParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaReplaceToolUpdateParam(let value): try OpenAI.BetaReplaceToolUpdateParam.coder.json(value)
                case .betaIncrementalToolUpdateParam(let value): try OpenAI.BetaIncrementalToolUpdateParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
