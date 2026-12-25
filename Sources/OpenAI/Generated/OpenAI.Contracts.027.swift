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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.Files.Content { get }
            func get(_ query: OpenAI.API.Files.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListFilesResponse
            func create(_ request: OpenAI.API.Files.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile
            func get(fileId: String) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile
            func delete(fileId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteFileResponse
        }
    }
}

extension OpenAI.API.Files: HTTP.Interface {}

extension OpenAI.API.Files.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        HTTP.Query.form(OpenAI.API.Files.Request.GetQueryQuery.self)
    }
}

extension OpenAI.API.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/files"
        HTTP.Body.multipart(OpenAI.API.Files.Request.Create.self)
    }
}

extension OpenAI.API.Files.GetFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/files"
        \.fileId
    }
}

extension OpenAI.API.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/files"
        \.fileId
    }
}

extension OpenAI.API.Files {
    public enum Request {}
}

extension OpenAI.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var purpose: String?
        public var limit: Int64?
        public var order: OpenAI.API.Files.Request.GetQueryQuery.Order?
        public var after: String?

        public init(purpose: String? = nil, limit: Int64? = nil, order: OpenAI.API.Files.Request.GetQueryQuery.Order? = nil, after: String? = nil) {
            self.purpose = purpose
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var purpose: OpenAI.API.Files.Request.Create.Values.Purpose
        public var expiresAfter: OpenAI.API.Files.Request.Create.Values.ExpiresAfter?

        public init(file: HTTP.Body.Multipart.File, purpose: OpenAI.API.Files.Request.Create.Values.Purpose, expiresAfter: OpenAI.API.Files.Request.Create.Values.ExpiresAfter? = nil) {
            self.file = file
            self.purpose = purpose
            self.expiresAfter = expiresAfter
        }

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

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var purpose: OpenAI.API.Files.Request.Create.Values.Purpose
            public var expiresAfter: OpenAI.API.Files.Request.Create.Values.ExpiresAfter?

            public init(purpose: OpenAI.API.Files.Request.Create.Values.Purpose, expiresAfter: OpenAI.API.Files.Request.Create.Values.ExpiresAfter? = nil) {
                self.purpose = purpose
                self.expiresAfter = expiresAfter
            }
        }
    }
}

extension OpenAI.API.Files.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Files.Request.Create.Values {
    public enum Purpose: String, Hashable, Sendable, Form.Coded {
        case assistants
        case batch
        case fineTune = "fine-tune"
        case vision
        case userData = "user_data"
        case evals
    }
}

extension OpenAI.API.Files.Request.Create.Values {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExpiresAfter: Hashable, Sendable, Form.Coded {
        public var anchor: String
        public var seconds: Int64

        public init(anchor: String, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}
