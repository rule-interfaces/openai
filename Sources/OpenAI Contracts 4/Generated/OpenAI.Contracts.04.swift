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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentProvenanceChecks: ContentProvenanceChecks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts4.ContentProvenanceChecks.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProvenanceResource
        }
    }
}

extension OpenAIContracts4.ContentProvenanceChecks: HTTP.Interface {}

extension OpenAIContracts4.ContentProvenanceChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/content_provenance_checks"
        HTTP.Body.multipart(OpenAIContracts4.ContentProvenanceChecks.Request.Create.self)
    }
}

extension OpenAIContracts4.ContentProvenanceChecks {
    public enum Request {}
}

extension OpenAIContracts4.ContentProvenanceChecks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension OpenAIContracts4.ContentProvenanceChecks.Request.Create {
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
}

extension OpenAIContracts4.ContentProvenanceChecks.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
