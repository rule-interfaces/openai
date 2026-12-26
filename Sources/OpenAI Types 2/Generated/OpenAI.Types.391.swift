public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingParamUnrestricted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialNetworkingParamUnrestricted.TypeValue

        public init() {
            self.type = .unrestricted
        }

        private init(type: OpenAI.VaultCredentialNetworkingParamUnrestricted.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.VaultCredentialNetworkingParamUnrestricted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialNetworkingParamUnrestricted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unrestricted
    }
}
