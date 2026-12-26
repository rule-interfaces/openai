public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.TypeValue
        public var secretValue: String

        public init(secretValue: String) {
            self.secretValue = secretValue
            self.type = .environmentVariable
        }

        private init(type: OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.TypeValue, secretValue: String) {
            self.type = type
            self.secretValue = secretValue
        }
    }
}

extension OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environmentVariable = "environment_variable"
    }
}
