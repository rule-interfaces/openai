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
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts3.Models.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListModelsResponse
            func get(model: String) async throws(OpenAI.Failure) -> OpenAI.Model
            func delete(model: String) async throws(OpenAI.Failure) -> OpenAI.DeleteModelResponse
        }
    }
}

extension OpenAIContracts3.Models: HTTP.Interface {}

extension OpenAIContracts3.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        HTTP.Query.form(OpenAIContracts3.Models.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        \.model
    }
}

extension OpenAIContracts3.Models.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/models"
        \.model
    }
}

extension OpenAIContracts3.Models {
    public enum Request {}
}

extension OpenAIContracts3.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.Models.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts3.Models.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts3.Models.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Models.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
