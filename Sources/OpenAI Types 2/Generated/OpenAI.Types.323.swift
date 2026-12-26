public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialAuthResourceStaticBearer: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialAuthResourceStaticBearer.TypeValue
        public var mcpServerUrl: String

        public init(mcpServerUrl: String) {
            self.mcpServerUrl = mcpServerUrl
            self.type = .staticBearer
        }

        private init(type: OpenAI.VaultCredentialAuthResourceStaticBearer.TypeValue, mcpServerUrl: String) {
            self.type = type
            self.mcpServerUrl = mcpServerUrl
        }
    }
}

extension OpenAI.VaultCredentialAuthResourceStaticBearer.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialAuthResourceStaticBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staticBearer = "static_bearer"
    }
}
