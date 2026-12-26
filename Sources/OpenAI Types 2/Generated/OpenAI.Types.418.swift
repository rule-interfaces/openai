public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingResourceUnrestricted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialNetworkingResourceUnrestricted.TypeValue

        public init() {
            self.type = .unrestricted
        }

        private init(type: OpenAI.VaultCredentialNetworkingResourceUnrestricted.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.VaultCredentialNetworkingResourceUnrestricted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialNetworkingResourceUnrestricted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unrestricted
    }
}
