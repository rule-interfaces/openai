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

extension OpenAIContracts3.FineTuning.Checkpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                fineTunedModelCheckpoint: String,
                _ query: OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery
            ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse
            func create(
                fineTunedModelCheckpoint: String,
                _ request: OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse
            func delete(fineTunedModelCheckpoint: String, permissionId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteFineTuningCheckpointPermissionResponse
        }
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions: HTTP.Interface {}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Query.form(OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Body.json(OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.Create.self)
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        \.permissionId
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions {
    public enum Request {}
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String?
        public var after: String?
        public var limit: Int64?
        public var order: OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order?

        public init(projectId: String? = nil, after: String? = nil, limit: Int64? = nil, order: OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil) {
            self.projectId = projectId
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}
