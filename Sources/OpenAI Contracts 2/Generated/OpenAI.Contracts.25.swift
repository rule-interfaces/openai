public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeySettings: ApiKeySettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource
            func update(_ request: OpenAIContracts2.Organization.ApiKeySettings.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource
        }
    }
}

extension OpenAIContracts2.Organization.ApiKeySettings: HTTP.Interface {}

extension OpenAIContracts2.Organization.ApiKeySettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/api_key_settings"
    }
}

extension OpenAIContracts2.Organization.ApiKeySettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/api_key_settings"
        HTTP.Body.json(OpenAIContracts2.Organization.ApiKeySettings.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.ApiKeySettings {
    public enum Request {}
}

extension OpenAIContracts2.Organization.ApiKeySettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creation: OpenAI.ApiKeyCreationSettingsInputParam

        public init(creation: OpenAI.ApiKeyCreationSettingsInputParam) {
            self.creation = creation
        }
    }
}
