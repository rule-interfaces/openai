public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationSettingsInputParam: Hashable, Sendable, JSON.Coded {
        public var userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowanceInputParam?
        public var serviceAccountKeys: OpenAI.ApiKeyCreationAllowanceInputParam?

        public init(userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowanceInputParam? = nil, serviceAccountKeys: OpenAI.ApiKeyCreationAllowanceInputParam? = nil) {
            self.userOwnedProjectKeys = userOwnedProjectKeys
            self.serviceAccountKeys = serviceAccountKeys
        }
    }
}
