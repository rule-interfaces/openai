public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.VideoMetadataCallOutputItemParam.TypeValue
        public var output: OpenAI.VideoMetadataCallOutputItemParam.Output
        public var id: String?
        public var execution: OpenAI.VideoMetadataCallOutputItemParam.Execution?

        public init(callId: String, output: OpenAI.VideoMetadataCallOutputItemParam.Output, id: String? = nil, execution: OpenAI.VideoMetadataCallOutputItemParam.Execution? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.execution = execution
            self.type = .videoMetadataCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.VideoMetadataCallOutputItemParam.TypeValue,
            output: OpenAI.VideoMetadataCallOutputItemParam.Output,
            id: String?,
            execution: OpenAI.VideoMetadataCallOutputItemParam.Execution?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.execution = execution
        }
    }
}

extension OpenAI.VideoMetadataCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoMetadataCallOutputItemParam.Execution {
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

extension OpenAI.VideoMetadataCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["width", "height", "duration_seconds", "has_audio"]) { return .videoMetadataParam(try OpenAI.VideoMetadataParam.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoMetadataParam(let value): try OpenAI.VideoMetadataParam.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VideoMetadataCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCallOutput = "video_metadata_call_output"
    }
}

extension OpenAI.VideoMetadataCallOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoMetadataCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadataParam(OpenAI.VideoMetadataParam)
        indirect case text(String)
        case other(JSON)
    }
}
