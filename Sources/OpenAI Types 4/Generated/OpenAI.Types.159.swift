public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VideoMetadataCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var execution: OpenAI.VideoMetadataCallOutput.Execution
        public var output: OpenAI.VideoMetadataCallOutput.Output

        public init(id: String, callId: String, execution: OpenAI.VideoMetadataCallOutput.Execution, output: OpenAI.VideoMetadataCallOutput.Output) {
            self.id = id
            self.callId = callId
            self.execution = execution
            self.output = output
            self.type = .videoMetadataCallOutput
        }

        private init(type: OpenAI.VideoMetadataCallOutput.TypeValue, id: String, callId: String, execution: OpenAI.VideoMetadataCallOutput.Execution, output: OpenAI.VideoMetadataCallOutput.Output) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.output = output
        }
    }
}

extension OpenAI.VideoMetadataCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoMetadataCallOutput.Execution {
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

extension OpenAI.VideoMetadataCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["width", "height", "duration_seconds", "has_audio"]) { return .videoMetadata(try OpenAI.VideoMetadata.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoMetadata(let value): try OpenAI.VideoMetadata.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VideoMetadataCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCallOutput = "video_metadata_call_output"
    }
}

extension OpenAI.VideoMetadataCallOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoMetadataCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadata(OpenAI.VideoMetadata)
        indirect case text(String)
        case other(JSON)
    }
}
