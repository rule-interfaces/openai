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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts2.Batches.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListBatchesResponse
            func create(_ request: OpenAIContracts2.Batches.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Batch
            func get(batchId: String) async throws(OpenAI.Failure) -> OpenAI.Batch
            func cancel(batchId: String) async throws(OpenAI.Failure) -> OpenAI.Batch
        }
    }
}

extension OpenAIContracts2.Batches: HTTP.Interface {}

extension OpenAIContracts2.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/batches"
        HTTP.Query.form(OpenAIContracts2.Batches.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Batches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batches"
        HTTP.Body.json(OpenAIContracts2.Batches.Request.Create.self)
    }
}

extension OpenAIContracts2.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/batches"
        \.batchId
    }
}

extension OpenAIContracts2.Batches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batches"
        \.batchId
        "cancel"
    }
}

extension OpenAIContracts2.Batches {
    public enum Request {}
}

extension OpenAIContracts2.Batches.Request {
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

extension OpenAIContracts2.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inputFileId: String
        public var endpoint: OpenAIContracts2.Batches.Request.Create.Endpoint
        public let completionWindow: OpenAIContracts2.Batches.Request.Create.CompletionWindow
        public var metadata: [String: String]?
        public var outputExpiresAfter: OpenAI.BatchFileExpirationAfter?

        public init(inputFileId: String, endpoint: OpenAIContracts2.Batches.Request.Create.Endpoint, metadata: [String: String]? = nil, outputExpiresAfter: OpenAI.BatchFileExpirationAfter? = nil) {
            self.inputFileId = inputFileId
            self.endpoint = endpoint
            self.metadata = metadata
            self.outputExpiresAfter = outputExpiresAfter
            self.completionWindow = ._24H
        }

        private init(
            inputFileId: String,
            endpoint: OpenAIContracts2.Batches.Request.Create.Endpoint,
            completionWindow: OpenAIContracts2.Batches.Request.Create.CompletionWindow,
            metadata: [String: String]?,
            outputExpiresAfter: OpenAI.BatchFileExpirationAfter?
        ) {
            self.inputFileId = inputFileId
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.metadata = metadata
            self.outputExpiresAfter = outputExpiresAfter
        }
    }
}

extension OpenAIContracts2.Batches.Request.Create.Endpoint {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAIContracts2.Batches.Request.Create.CompletionWindow {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Batches.Request.Create {
    public enum Endpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1Responses
        case v1ChatCompletions
        case v1Embeddings
        case v1Completions
        case v1Moderations
        case v1ImagesGenerations
        case v1ImagesEdits
        case v1Videos
        case other(String)
    }
}

extension OpenAIContracts2.Batches.Request.Create {
    public enum CompletionWindow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}
