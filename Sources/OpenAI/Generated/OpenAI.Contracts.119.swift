public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Uploads.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Upload
            func cancel(uploadId: String) async throws(OpenAI.Failure) -> OpenAI.Upload
            func complete(uploadId: String, _ request: OpenAI.API.Uploads.Request.Complete) async throws(OpenAI.Failure) -> OpenAI.Upload
            func parts(uploadId: String, _ request: OpenAI.API.Uploads.Request.Parts) async throws(OpenAI.Failure) -> OpenAI.UploadPart
        }
    }
}

extension OpenAI.API.Uploads: HTTP.Interface {}

extension OpenAI.API.Uploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/uploads"
        HTTP.Body.json(OpenAI.API.Uploads.Request.Create.self)
    }
}

extension OpenAI.API.Uploads.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/uploads"
        \.uploadId
        "cancel"
    }
}

extension OpenAI.API.Uploads.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/uploads"
        \.uploadId
        "complete"
        HTTP.Body.json(OpenAI.API.Uploads.Request.Complete.self)
    }
}

extension OpenAI.API.Uploads.Parts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/uploads"
        \.uploadId
        "parts"
        HTTP.Body.multipart(OpenAI.API.Uploads.Request.Parts.self)
    }
}

extension OpenAI.API.Uploads {
    public enum Request {}
}

extension OpenAI.API.Uploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filename: String
        public var purpose: OpenAI.API.Uploads.Request.Create.Purpose
        public var bytes: Int64
        public var mimeType: String
        public var expiresAfter: OpenAI.FileExpirationAfter?

        public init(filename: String, purpose: OpenAI.API.Uploads.Request.Create.Purpose, bytes: Int64, mimeType: String, expiresAfter: OpenAI.FileExpirationAfter? = nil) {
            self.filename = filename
            self.purpose = purpose
            self.bytes = bytes
            self.mimeType = mimeType
            self.expiresAfter = expiresAfter
        }
    }
}

extension OpenAI.API.Uploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public var partIds: [String]
        public var md5: String?

        public init(partIds: [String], md5: String? = nil) {
            self.partIds = partIds
            self.md5 = md5
        }
    }
}

extension OpenAI.API.Uploads.Request {
    public struct Parts: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var data: HTTP.Body.Multipart.File

        public init(data: HTTP.Body.Multipart.File) {
            self.data = data
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let data = files["data"]?.first else { return nil }
            self.init(data: data)
        }

        public var values: Values { .init() }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["data"] = [data]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {

            public init() {
            }
        }
    }
}

extension OpenAI.API.Uploads.Request.Create {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case assistants
        case batch
        case fineTune
        case vision
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "assistants": .assistants
                case "batch": .batch
                case "fine-tune": .fineTune
                case "vision": .vision
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .assistants: "assistants"
            case .batch: "batch"
            case .fineTune: "fine-tune"
            case .vision: "vision"
            case .other(let value): value
            }
        }
    }
}
