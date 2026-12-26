public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaVideoMetadataCallOutputItemParam.TypeValue
        public var output: OpenAI.BetaVideoMetadataCallOutputItemParam.Output
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var execution: OpenAI.BetaVideoMetadataCallOutputItemParam.Execution?

        public init(
            callId: String,
            output: OpenAI.BetaVideoMetadataCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            execution: OpenAI.BetaVideoMetadataCallOutputItemParam.Execution? = nil
        ) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.execution = execution
            self.type = .videoMetadataCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.BetaVideoMetadataCallOutputItemParam.TypeValue,
            output: OpenAI.BetaVideoMetadataCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            execution: OpenAI.BetaVideoMetadataCallOutputItemParam.Execution?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.execution = execution
        }
    }
}

extension OpenAI.BetaVideoMetadataCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoMetadataCallOutputItemParam.Execution {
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

extension OpenAI.BetaVideoMetadataCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["width", "height", "duration_seconds", "has_audio"]) {
                    return .betaVideoMetadataParam(try OpenAI.BetaVideoMetadataParam.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaVideoMetadataParam(let value): try OpenAI.BetaVideoMetadataParam.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaVideoMetadataCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCallOutput = "video_metadata_call_output"
    }
}

extension OpenAI.BetaVideoMetadataCallOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoMetadataCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMetadataParam(OpenAI.BetaVideoMetadataParam)
        indirect case text(String)
        case other(JSON)
    }
}
