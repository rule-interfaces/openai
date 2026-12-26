public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationSettings: Hashable, Sendable, JSON.Coded {
        public var userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowance
        public var serviceAccountKeys: OpenAI.ApiKeyCreationAllowance

        public init(userOwnedProjectKeys: OpenAI.ApiKeyCreationAllowance, serviceAccountKeys: OpenAI.ApiKeyCreationAllowance) {
            self.userOwnedProjectKeys = userOwnedProjectKeys
            self.serviceAccountKeys = serviceAccountKeys
        }
    }
}
