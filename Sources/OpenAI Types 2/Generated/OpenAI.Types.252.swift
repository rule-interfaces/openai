public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateVaultCredentialAuthParamStaticBearer: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RotateVaultCredentialAuthParamStaticBearer.TypeValue
        public var token: String

        public init(token: String) {
            self.token = token
            self.type = .staticBearer
        }

        private init(type: OpenAI.RotateVaultCredentialAuthParamStaticBearer.TypeValue, token: String) {
            self.type = type
            self.token = token
        }
    }
}

extension OpenAI.RotateVaultCredentialAuthParamStaticBearer.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RotateVaultCredentialAuthParamStaticBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticBearer = "static_bearer"
    }
}
