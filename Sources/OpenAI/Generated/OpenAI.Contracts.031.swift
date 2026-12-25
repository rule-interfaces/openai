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

extension OpenAI.API.FineTuning.Checkpoints {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                fineTunedModelCheckpoint: String,
                _ query: OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery
            ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse
            func create(
                fineTunedModelCheckpoint: String,
                _ request: OpenAI.API.FineTuning.Checkpoints.Permissions.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse
            func delete(fineTunedModelCheckpoint: String, permissionId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteFineTuningCheckpointPermissionResponse
        }
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions: HTTP.Interface {}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Query.form(OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.self)
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Body.json(OpenAI.API.FineTuning.Checkpoints.Permissions.Request.Create.self)
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        \.permissionId
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions {
    public enum Request {}
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String?
        public var after: String?
        public var limit: Int64?
        public var order: OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order?

        public init(projectId: String? = nil, after: String? = nil, limit: Int64? = nil, order: OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil) {
            self.projectId = projectId
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}

extension OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
