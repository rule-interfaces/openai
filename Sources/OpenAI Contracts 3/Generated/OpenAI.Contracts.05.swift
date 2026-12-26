public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenAIContracts3.Files.Content { get }
            func get(_ query: OpenAIContracts3.Files.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListFilesResponse
            func create(_ request: OpenAIContracts3.Files.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile
            func get(fileId: String) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile
            func delete(fileId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteFileResponse
        }
    }
}

extension OpenAIContracts3.Files: HTTP.Interface {}

extension OpenAIContracts3.Files.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        HTTP.Query.form(OpenAIContracts3.Files.Request.GetQueryQuery.self)
    }
}

extension OpenAIContracts3.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        HTTP.Body.multipart(OpenAIContracts3.Files.Request.Create.self)
    }
}

extension OpenAIContracts3.Files.GetFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileId
    }
}

extension OpenAIContracts3.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/files"
        \.fileId
    }
}

extension OpenAIContracts3.Files {
    public enum Request {}
}

extension OpenAIContracts3.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var purpose: String?
        public var limit: Int64?
        public var order: OpenAIContracts3.Files.Request.GetQueryQuery.Order?
        public var after: String?

        public init(purpose: String? = nil, limit: Int64? = nil, order: OpenAIContracts3.Files.Request.GetQueryQuery.Order? = nil, after: String? = nil) {
            self.purpose = purpose
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts3.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var purpose: OpenAIContracts3.Files.Request.Create.Values.Purpose
        public var expiresAfter: OpenAI.FileExpirationAfterForm?

        public init(file: HTTP.Body.Multipart.File, purpose: OpenAIContracts3.Files.Request.Create.Values.Purpose, expiresAfter: OpenAI.FileExpirationAfterForm? = nil) {
            self.file = file
            self.purpose = purpose
            self.expiresAfter = expiresAfter
        }
    }
}

extension OpenAIContracts3.Files.Request.GetQueryQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Files.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.Files.Request.Create.Values.Purpose {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Files.Request.Create.Values {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case assistants
        case batch
        case fineTune = "fine-tune"
        case vision
        case userData = "user_data"
        case evals
    }
}

extension OpenAIContracts3.Files.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, purpose: values.purpose, expiresAfter: values.expiresAfter)
    }

    public var values: Values { .init(purpose: purpose, expiresAfter: expiresAfter) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OpenAIContracts3.Files.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var purpose: OpenAIContracts3.Files.Request.Create.Values.Purpose
        public var expiresAfter: OpenAI.FileExpirationAfterForm?

        public init(purpose: OpenAIContracts3.Files.Request.Create.Values.Purpose, expiresAfter: OpenAI.FileExpirationAfterForm? = nil) {
            self.purpose = purpose
            self.expiresAfter = expiresAfter
        }
    }
}
