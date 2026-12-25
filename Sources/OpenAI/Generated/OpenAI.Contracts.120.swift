public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.VectorStores.FileBatches {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(vectorStoreId: String, batchId: String, _ query: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse
        }
    }
}

extension OpenAI.API.VectorStores.FileBatches.Files: HTTP.Interface {}

extension OpenAI.API.VectorStores.FileBatches.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
        "files"
        HTTP.Query.form(OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.self)
    }
}

extension OpenAI.API.VectorStores.FileBatches.Files {
    public enum Request {}
}

extension OpenAI.API.VectorStores.FileBatches.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Order?
        public var after: String?
        public var before: String?
        public var filter: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Filter?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            filter: OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery.Filter? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.filter = filter
        }
    }
}

extension OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.VectorStores.FileBatches.Files.Request.GetQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded {
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}
