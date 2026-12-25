public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var index: Int64

        public init(type: String, fileId: String, index: Int64) {
            self.type = type
            self.fileId = fileId
            self.index = index
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]

        public init(token: String, logprob: Double, bytes: [Int64]) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}

extension OpenAI {
    public enum ConfigurationToolEntry: Hashable, Sendable, JSON.Coded {
        indirect case toolDefinitionEntryParam(OpenAI.ToolDefinitionEntryParam)
        indirect case toolReferenceEntryParam(OpenAI.ToolReferenceEntryParam)
        case other(JSON)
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
}
