public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.VectorStores {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.VectorStores.Files.Content { get }
            func get(vectorStoreId: String, _ query: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse
            func create(vectorStoreId: String, _ request: OpenAI.API.VectorStores.Files.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject
            func get(vectorStoreId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject
            func update(vectorStoreId: String, fileId: String, _ request: OpenAI.API.VectorStores.Files.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject
            func delete(vectorStoreId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreFileResponse
        }
    }
}

extension OpenAI.API.VectorStores.Files: HTTP.Interface {}

extension OpenAI.API.VectorStores.Files.GetVectorStoreIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        HTTP.Query.form(OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.self)
    }
}

extension OpenAI.API.VectorStores.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        HTTP.Body.json(OpenAI.API.VectorStores.Files.Request.Create.self)
    }
}

extension OpenAI.API.VectorStores.Files.GetVectorStoreIdFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
    }
}

extension OpenAI.API.VectorStores.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
        HTTP.Body.json(OpenAI.API.VectorStores.Files.Request.Update.self)
    }
}

extension OpenAI.API.VectorStores.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
    }
}

extension OpenAI.API.VectorStores.Files {
    public enum Request {}
}

extension OpenAI.API.VectorStores.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetVectorStoreIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Order?
        public var after: String?
        public var before: String?
        public var filter: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Filter?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            filter: OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery.Filter? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.filter = filter
        }
    }
}

extension OpenAI.API.VectorStores.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var chunkingStrategy: OpenAI.ChunkingStrategyRequestParam?
        public var attributes: [String: OpenAI.API.VectorStores.Files.Request.Create.Attributes]?

        public init(fileId: String, chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil, attributes: [String: OpenAI.API.VectorStores.Files.Request.Create.Attributes]? = nil) {
            self.fileId = fileId
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension OpenAI.API.VectorStores.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: OpenAI.API.VectorStores.Files.Request.Update.Attributes]?

        public init(attributes: [String: OpenAI.API.VectorStores.Files.Request.Update.Attributes]? = nil) {
            self.attributes = attributes
        }
    }
}

extension OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.VectorStores.Files.Request.GetVectorStoreIdQueryQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded {
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}

extension OpenAI.API.VectorStores.Files.Request.Create {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.VectorStores.Files.Request.Update {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
