public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAIContracts3.VectorStores.FileBatches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(
                vectorStoreId: String,
                batchId: String,
                _ query: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery
            ) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoreFilesResponse
        }
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files: HTTP.Interface {}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
        "files"
        HTTP.Query.form(OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.self)
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files {
    public enum Request {}
}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Order?
        public var after: String?
        public var before: String?
        public var filter: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Filter?

        public init(
            limit: Int64? = nil,
            order: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            filter: OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Filter? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.filter = filter
        }
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery.Filter {
    public var description: String { rawValue }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Files.Request.GetQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}
