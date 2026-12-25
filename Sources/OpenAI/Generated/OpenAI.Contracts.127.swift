public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentProvenanceChecks: ContentProvenanceChecks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.ContentProvenanceChecks.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProvenanceResource
        }
    }
}

extension OpenAI.API.ContentProvenanceChecks: HTTP.Interface {}

extension OpenAI.API.ContentProvenanceChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/content_provenance_checks"
        HTTP.Body.multipart(OpenAI.API.ContentProvenanceChecks.Request.Create.self)
    }
}

extension OpenAI.API.ContentProvenanceChecks {
    public enum Request {}
}

extension OpenAI.API.ContentProvenanceChecks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let file = files["file"]?.first else { return nil }
            self.init(file: file)
        }

        public var values: Values { .init() }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["file"] = [file]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {

            public init() {
            }
        }
    }
}
