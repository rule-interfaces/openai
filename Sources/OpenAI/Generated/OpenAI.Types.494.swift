public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var execution: OpenAI.VideoReadCallOutputItemParam.Execution
        public var status: String
        public var output: OpenAI.VideoReadCallOutputItemParam.Output
        public var id: String?

        public init(callId: String, type: String, execution: OpenAI.VideoReadCallOutputItemParam.Execution, status: String, output: OpenAI.VideoReadCallOutputItemParam.Output, id: String? = nil) {
            self.callId = callId
            self.type = type
            self.execution = execution
            self.status = status
            self.output = output
            self.id = id
        }
    }
}

extension OpenAI.VideoReadCallOutputItemParam {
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

extension OpenAI.VideoReadCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMediaParam(OpenAI.VideoMediaParam)
        indirect case text(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .videoMediaParam(try OpenAI.VideoMediaParam.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .videoMediaParam(let value): try OpenAI.VideoMediaParam.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HybridSearchOptions: Hashable, Sendable, JSON.Coded {
        public var embeddingWeight: Double
        public var textWeight: Double

        public init(embeddingWeight: Double, textWeight: Double) {
            self.embeddingWeight = embeddingWeight
            self.textWeight = textWeight
        }
    }
}
