public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeyExpiryPolicy: ApiKeyExpiryPolicy.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyExpiryPolicyResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "api_key_expiry_policy"
    }
}
