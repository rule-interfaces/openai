public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTopLogProb: Hashable, Sendable, JSON.Coded {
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
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCoordParam: Hashable, Sendable, JSON.Coded {
        public var x: Int64
        public var y: Int64

        public init(x: Int64, y: Int64) {
            self.x = x
            self.y = y
        }
    }
}

extension OpenAI {
    public enum BetaConfigurationToolEntry: Hashable, Sendable, JSON.Coded {
        indirect case betaToolDefinitionEntryParam(OpenAI.BetaToolDefinitionEntryParam)
        indirect case betaToolReferenceEntryParam(OpenAI.BetaToolReferenceEntryParam)
        case other(JSON)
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
}
