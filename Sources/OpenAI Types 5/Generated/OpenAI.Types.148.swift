public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialAuthResourceEnvironmentVariable.TypeValue
        public var secretName: String
        public var networking: OpenAI.VaultCredentialNetworkingResource

        public init(secretName: String, networking: OpenAI.VaultCredentialNetworkingResource) {
            self.secretName = secretName
            self.networking = networking
            self.type = .environmentVariable
        }

        private init(type: OpenAI.VaultCredentialAuthResourceEnvironmentVariable.TypeValue, secretName: String, networking: OpenAI.VaultCredentialNetworkingResource) {
            self.type = type
            self.secretName = secretName
            self.networking = networking
        }
    }
}

extension OpenAI.VaultCredentialAuthResourceEnvironmentVariable.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialAuthResourceEnvironmentVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environmentVariable = "environment_variable"
    }
}
