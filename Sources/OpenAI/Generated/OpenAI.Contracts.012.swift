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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Batches.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListBatchesResponse
            func create(_ request: OpenAI.API.Batches.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Batch
            func get(batchId: String) async throws(OpenAI.Failure) -> OpenAI.Batch
            func cancel(batchId: String) async throws(OpenAI.Failure) -> OpenAI.Batch
        }
    }
}

extension OpenAI.API.Batches: HTTP.Interface {}

extension OpenAI.API.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/batches"
        HTTP.Query.form(OpenAI.API.Batches.Request.ListQuery.self)
    }
}

extension OpenAI.API.Batches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batches"
        HTTP.Body.json(OpenAI.API.Batches.Request.Create.self)
    }
}

extension OpenAI.API.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/batches"
        \.batchId
    }
}

extension OpenAI.API.Batches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batches"
        \.batchId
        "cancel"
    }
}

extension OpenAI.API.Batches {
    public enum Request {}
}

extension OpenAI.API.Batches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OpenAI.API.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inputFileId: String
        public var endpoint: OpenAI.API.Batches.Request.Create.Endpoint
        public var completionWindow: String
        public var metadata: [String: String]?
        public var outputExpiresAfter: OpenAI.BatchFileExpirationAfter?

        public init(
            inputFileId: String,
            endpoint: OpenAI.API.Batches.Request.Create.Endpoint,
            completionWindow: String,
            metadata: [String: String]? = nil,
            outputExpiresAfter: OpenAI.BatchFileExpirationAfter? = nil
        ) {
            self.inputFileId = inputFileId
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.metadata = metadata
            self.outputExpiresAfter = outputExpiresAfter
        }
    }
}

extension OpenAI.API.Batches.Request.Create {
    public enum Endpoint: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case v1Responses
        case v1ChatCompletions
        case v1Embeddings
        case v1Completions
        case v1Moderations
        case v1ImagesGenerations
        case v1ImagesEdits
        case v1Videos
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "/v1/responses": .v1Responses
                case "/v1/chat/completions": .v1ChatCompletions
                case "/v1/embeddings": .v1Embeddings
                case "/v1/completions": .v1Completions
                case "/v1/moderations": .v1Moderations
                case "/v1/images/generations": .v1ImagesGenerations
                case "/v1/images/edits": .v1ImagesEdits
                case "/v1/videos": .v1Videos
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .v1Responses: "/v1/responses"
            case .v1ChatCompletions: "/v1/chat/completions"
            case .v1Embeddings: "/v1/embeddings"
            case .v1Completions: "/v1/completions"
            case .v1Moderations: "/v1/moderations"
            case .v1ImagesGenerations: "/v1/images/generations"
            case .v1ImagesEdits: "/v1/images/edits"
            case .v1Videos: "/v1/videos"
            case .other(let value): value
            }
        }
    }
}
