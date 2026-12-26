public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedding: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var embedding: OpenAI.Embedding.EmbeddingValue
        public let object: OpenAI.Embedding.Object

        public init(index: Int64, embedding: OpenAI.Embedding.EmbeddingValue) {
            self.index = index
            self.embedding = embedding
            self.object = .embedding
        }

        private init(index: Int64, embedding: OpenAI.Embedding.EmbeddingValue, object: OpenAI.Embedding.Object) {
            self.index = index
            self.embedding = embedding
            self.object = object
        }
    }
}

extension OpenAI.Embedding.EmbeddingValue {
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

extension OpenAI.Embedding.Object {
    public var description: String { rawValue }
}

extension OpenAI.Embedding {
    public enum EmbeddingValue: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
    }
}

extension OpenAI.Embedding {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}
