public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: OpenAI.VideoMetadataCallOutputItemParam.Output
        public var id: String?
        public var execution: OpenAI.VideoMetadataCallOutputItemParam.Execution?

        public init(callId: String, type: String, output: OpenAI.VideoMetadataCallOutputItemParam.Output, id: String? = nil, execution: OpenAI.VideoMetadataCallOutputItemParam.Execution? = nil) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.execution = execution
        }
    }
}

extension OpenAI.VideoMetadataCallOutputItemParam {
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

extension OpenAI.VideoMetadataCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadataParam(OpenAI.VideoMetadataParam)
        indirect case text(String)
        case other(JSON)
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
}
