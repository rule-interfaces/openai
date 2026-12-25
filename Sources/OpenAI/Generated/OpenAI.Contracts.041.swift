public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Live: Live.Interface, Sendable {
        public protocol Interface {
            var sessions: OpenAI.API.Live.Sessions { get }
        }
    }
}

extension OpenAI.API.Live: HTTP.Interface {}

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Models.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListModelsResponse
            func get(model: String) async throws(OpenAI.Failure) -> OpenAI.Model
            func delete(model: String) async throws(OpenAI.Failure) -> OpenAI.DeleteModelResponse
        }
    }
}

extension OpenAI.API.Models: HTTP.Interface {}

extension OpenAI.API.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        HTTP.Query.form(OpenAI.API.Models.Request.ListQuery.self)
    }
}

extension OpenAI.API.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        \.model
    }
}

extension OpenAI.API.Models.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/models"
        \.model
    }
}

extension OpenAI.API.Models {
    public enum Request {}
}

extension OpenAI.API.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Models.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Models.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Models.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
