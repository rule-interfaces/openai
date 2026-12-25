public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeySettings: ApiKeySettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource
            func update(_ request: OpenAI.API.Organization.ApiKeySettings.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource
        }
    }
}

extension OpenAI.API.Organization.ApiKeySettings: HTTP.Interface {}

extension OpenAI.API.Organization.ApiKeySettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/api_key_settings"
    }
}

extension OpenAI.API.Organization.ApiKeySettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/api_key_settings"
        HTTP.Body.json(OpenAI.API.Organization.ApiKeySettings.Request.Update.self)
    }
}

extension OpenAI.API.Organization.ApiKeySettings {
    public enum Request {}
}

extension OpenAI.API.Organization.ApiKeySettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creation: OpenAI.ApiKeyCreationSettingsInputParam

        public init(creation: OpenAI.ApiKeyCreationSettingsInputParam) {
            self.creation = creation
        }
    }
}
