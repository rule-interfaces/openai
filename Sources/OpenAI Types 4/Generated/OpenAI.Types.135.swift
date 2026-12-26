public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.TypeValue
        public var secretName: String
        public var secretValue: String
        public var networking: OpenAI.VaultCredentialNetworkingParam

        public init(secretName: String, secretValue: String, networking: OpenAI.VaultCredentialNetworkingParam) {
            self.secretName = secretName
            self.secretValue = secretValue
            self.networking = networking
            self.type = .environmentVariable
        }

        private init(type: OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.TypeValue, secretName: String, secretValue: String, networking: OpenAI.VaultCredentialNetworkingParam) {
            self.type = type
            self.secretName = secretName
            self.secretValue = secretValue
            self.networking = networking
        }
    }
}

extension OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environmentVariable = "environment_variable"
    }
}
