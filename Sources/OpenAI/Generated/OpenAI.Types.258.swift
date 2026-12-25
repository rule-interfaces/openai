public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedding: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var embedding: OpenAI.Embedding.EmbeddingValue
        public var object: String

        public init(index: Int64, embedding: OpenAI.Embedding.EmbeddingValue, object: String) {
            self.index = index
            self.embedding = embedding
            self.object = object
        }
    }
}

extension OpenAI.Embedding {
    public enum EmbeddingValue: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                    if json.isString { return .text(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(Double.coder).json(value)
                    case .text(let value): try IETF.RFC.`4648`.Base64.Bytes.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var score: Double
        public var passed: Bool
        public var type: String?
        public var sample: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(name: String, score: Double, passed: Bool, type: String? = nil, sample: JSON? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.score = score
            self.passed = passed
            self.type = type
            self.sample = sample
            self.additional = additional
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalApiError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileContentSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: [OpenAI.EvalJsonlFileContentSource.Content]

        public init(type: String, content: [OpenAI.EvalJsonlFileContentSource.Content]) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.EvalJsonlFileContentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var sample: JSON?

        public init(item: JSON, sample: JSON? = nil) {
            self.item = item
            self.sample = sample
        }
    }
}
