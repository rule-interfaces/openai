public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelPermissions: ModelPermissions.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions
            func update(projectId: String, _ request: OpenAI.API.Organization.Projects.ModelPermissions.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions
            func delete(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissionsDeleteResponse
        }
    }
}

extension OpenAI.API.Organization.Projects.ModelPermissions: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.ModelPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "model_permissions"
    }
}

extension OpenAI.API.Organization.Projects.ModelPermissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "model_permissions"
        HTTP.Body.json(OpenAI.API.Organization.Projects.ModelPermissions.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.ModelPermissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "model_permissions"
    }
}

extension OpenAI.API.Organization.Projects.ModelPermissions {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.ModelPermissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.API.Organization.Projects.ModelPermissions.Request.Update.Mode
        public var modelIds: [String]

        public init(mode: OpenAI.API.Organization.Projects.ModelPermissions.Request.Update.Mode, modelIds: [String]) {
            self.mode = mode
            self.modelIds = modelIds
        }
    }
}

extension OpenAI.API.Organization.Projects.ModelPermissions.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case allowList
        case denyList
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "allow_list": .allowList
                case "deny_list": .denyList
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .allowList: "allow_list"
            case .denyList: "deny_list"
            case .other(let value): value
            }
        }
    }
}
