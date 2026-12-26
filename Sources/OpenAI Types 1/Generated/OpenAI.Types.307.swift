public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaContainerNetworkPolicyDisabledParam.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenAI.BetaContainerNetworkPolicyDisabledParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaContainerNetworkPolicyDisabledParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaContainerNetworkPolicyDisabledParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
