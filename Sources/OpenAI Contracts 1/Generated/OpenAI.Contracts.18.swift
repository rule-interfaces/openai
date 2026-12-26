public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedToolPermissions: HostedToolPermissions.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions
            func update(projectId: String, _ request: OpenAIContracts1.Organization.Projects.HostedToolPermissions.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions
        }
    }
}

extension OpenAIContracts1.Organization.Projects.HostedToolPermissions: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.HostedToolPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "hosted_tool_permissions"
    }
}

extension OpenAIContracts1.Organization.Projects.HostedToolPermissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "hosted_tool_permissions"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.HostedToolPermissions.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.HostedToolPermissions {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.HostedToolPermissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fileSearch: OpenAI.HostedToolPermissionUpdate?
        public var webSearch: OpenAI.HostedToolPermissionUpdate?
        public var imageGeneration: OpenAI.HostedToolPermissionUpdate?
        public var mcp: OpenAI.HostedToolPermissionUpdate?
        public var codeInterpreter: OpenAI.HostedToolPermissionUpdate?

        public init(
            fileSearch: OpenAI.HostedToolPermissionUpdate? = nil,
            webSearch: OpenAI.HostedToolPermissionUpdate? = nil,
            imageGeneration: OpenAI.HostedToolPermissionUpdate? = nil,
            mcp: OpenAI.HostedToolPermissionUpdate? = nil,
            codeInterpreter: OpenAI.HostedToolPermissionUpdate? = nil
        ) {
            self.fileSearch = fileSearch
            self.webSearch = webSearch
            self.imageGeneration = imageGeneration
            self.mcp = mcp
            self.codeInterpreter = codeInterpreter
        }
    }
}
