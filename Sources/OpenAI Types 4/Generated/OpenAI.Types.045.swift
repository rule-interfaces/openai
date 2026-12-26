public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeySettingsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationApiKeySettingsResource.Object
        public var creation: OpenAI.ApiKeyCreationSettings?

        public init(creation: OpenAI.ApiKeyCreationSettings? = nil) {
            self.creation = creation
            self.object = .organizationApiKeySettings
        }

        private init(object: OpenAI.OrganizationApiKeySettingsResource.Object, creation: OpenAI.ApiKeyCreationSettings?) {
            self.object = object
            self.creation = creation
        }
    }
}

extension OpenAI.OrganizationApiKeySettingsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationApiKeySettingsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationApiKeySettings = "organization.api_key_settings"
    }
}
