public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaVideoMetadataCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var execution: OpenAI.BetaVideoMetadataCallOutput.Execution
        public var output: OpenAI.BetaVideoMetadataCallOutput.Output
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, execution: OpenAI.BetaVideoMetadataCallOutput.Execution, output: OpenAI.BetaVideoMetadataCallOutput.Output, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.execution = execution
            self.output = output
            self.agent = agent
            self.type = .videoMetadataCallOutput
        }

        private init(
            type: OpenAI.BetaVideoMetadataCallOutput.TypeValue,
            id: String,
            callId: String,
            execution: OpenAI.BetaVideoMetadataCallOutput.Execution,
            output: OpenAI.BetaVideoMetadataCallOutput.Output,
            agent: OpenAI.BetaAgentTag?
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

extension OpenAI.BetaVideoMetadataCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoMetadataCallOutput.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaVideoMetadataCallOutput.Output {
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

extension OpenAI.BetaVideoMetadataCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCallOutput = "video_metadata_call_output"
    }
}

extension OpenAI.BetaVideoMetadataCallOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoMetadataCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMetadata(OpenAI.BetaVideoMetadata)
        indirect case text(String)
        case other(JSON)
    }
}
