public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum BetaConfigurationToolEntry: Hashable, Sendable, JSON.Coded {
        indirect case betaToolDefinitionEntryParam(OpenAI.BetaToolDefinitionEntryParam)
        indirect case betaToolReferenceEntryParam(OpenAI.BetaToolReferenceEntryParam)
        case other(JSON)
    }
}

extension OpenAI.BetaConfigurationToolEntry {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["definition"]) { return .betaToolDefinitionEntryParam(try OpenAI.BetaToolDefinitionEntryParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["reference"]) { return .betaToolReferenceEntryParam(try OpenAI.BetaToolReferenceEntryParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaToolDefinitionEntryParam(let value): try OpenAI.BetaToolDefinitionEntryParam.coder.json(value)
                case .betaToolReferenceEntryParam(let value): try OpenAI.BetaToolReferenceEntryParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
