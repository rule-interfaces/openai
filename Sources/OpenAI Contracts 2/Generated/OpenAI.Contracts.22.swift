public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts2.Embeddings.Request.Create) async throws(OpenAI.Failure) -> OpenAI.CreateEmbeddingResponse
        }
    }
}

extension OpenAIContracts2.Embeddings: HTTP.Interface {}

extension OpenAIContracts2.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/embeddings"
        HTTP.Body.json(OpenAIContracts2.Embeddings.Request.Create.self)
    }
}

extension OpenAIContracts2.Embeddings {
    public enum Request {}
}

extension OpenAIContracts2.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: OpenAIContracts2.Embeddings.Request.Create.Input
        public var model: OpenAIContracts2.Embeddings.Request.Create.Model
        public var encodingFormat: OpenAIContracts2.Embeddings.Request.Create.EncodingFormat?
        public var dimensions: Int64?
        public var user: String?

        public init(
            input: OpenAIContracts2.Embeddings.Request.Create.Input,
            model: OpenAIContracts2.Embeddings.Request.Create.Model,
            encodingFormat: OpenAIContracts2.Embeddings.Request.Create.EncodingFormat? = nil,
            dimensions: Int64? = nil,
            user: String? = nil
        ) {
            self.input = input
            self.model = model
            self.encodingFormat = encodingFormat
            self.dimensions = dimensions
            self.user = user
        }
    }
}

extension OpenAIContracts2.Embeddings.Request.Create.Input {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerListList(try JSON.Array(JSON.Array(Int64.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .integerListList(let value): try JSON.Array(JSON.Array(Int64.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Embeddings.Request.Create.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text-embedding-ada-002": .textEmbeddingAda002
            case "text-embedding-3-small": .textEmbedding3Small
            case "text-embedding-3-large": .textEmbedding3Large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textEmbeddingAda002: "text-embedding-ada-002"
        case .textEmbedding3Small: "text-embedding-3-small"
        case .textEmbedding3Large: "text-embedding-3-large"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Embeddings.Request.Create.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("text-embedding-ada-002"), .string("text-embedding-3-small"), .string("text-embedding-3-large")].contains(json) {
                    return .choice(try OpenAIContracts2.Embeddings.Request.Create.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts2.Embeddings.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Embeddings.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textEmbeddingAda002
        case textEmbedding3Small
        case textEmbedding3Large
        case other(String)
    }
}

extension OpenAIContracts2.Embeddings.Request.Create.EncodingFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float": .float
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .float: "float"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case integerList([Int64])
        indirect case integerListList([[Int64]])
        case other(JSON)
    }
}

extension OpenAIContracts2.Embeddings.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts2.Embeddings.Request.Create.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts2.Embeddings.Request.Create {
    public enum EncodingFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float
        case base64
        case other(String)
    }
}
