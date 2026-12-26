public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVaultCredentialAuthParamStaticBearer: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateVaultCredentialAuthParamStaticBearer.TypeValue
        public var mcpServerUrl: String
        public var token: String

        public init(mcpServerUrl: String, token: String) {
            self.mcpServerUrl = mcpServerUrl
            self.token = token
            self.type = .staticBearer
        }

        private init(type: OpenAI.CreateVaultCredentialAuthParamStaticBearer.TypeValue, mcpServerUrl: String, token: String) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
            self.token = token
        }
    }
}

extension OpenAI.CreateVaultCredentialAuthParamStaticBearer.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateVaultCredentialAuthParamStaticBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticBearer = "static_bearer"
    }
}
