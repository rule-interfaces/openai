public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum ConfigurationToolEntry: Hashable, Sendable, JSON.Coded {
        indirect case toolDefinitionEntryParam(OpenAI.ToolDefinitionEntryParam)
        indirect case toolReferenceEntryParam(OpenAI.ToolReferenceEntryParam)
        case other(JSON)
    }
}

extension OpenAI.ConfigurationToolEntry {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["definition"]) { return .toolDefinitionEntryParam(try OpenAI.ToolDefinitionEntryParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["reference"]) { return .toolReferenceEntryParam(try OpenAI.ToolReferenceEntryParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolDefinitionEntryParam(let value): try OpenAI.ToolDefinitionEntryParam.coder.json(value)
                case .toolReferenceEntryParam(let value): try OpenAI.ToolReferenceEntryParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
