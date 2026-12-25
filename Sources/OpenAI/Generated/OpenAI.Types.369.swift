public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var execution: OpenAI.BetaVideoMetadataCallOutput.Execution
        public var output: OpenAI.BetaVideoMetadataCallOutput.Output
        public var agent: OpenAI.BetaAgentTag?

        public init(
            type: String,
            id: String,
            callId: String,
            execution: OpenAI.BetaVideoMetadataCallOutput.Execution,
            output: OpenAI.BetaVideoMetadataCallOutput.Output,
            agent: OpenAI.BetaAgentTag? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.output = output
            self.agent = agent
        }
    }
}

extension OpenAI.BetaVideoMetadataCallOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaVideoMetadataCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMetadata(OpenAI.BetaVideoMetadata)
        indirect case text(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["width", "height", "duration_seconds", "has_audio"]) { return .betaVideoMetadata(try OpenAI.BetaVideoMetadata.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaVideoMetadata(let value): try OpenAI.BetaVideoMetadata.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
