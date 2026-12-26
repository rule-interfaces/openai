public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ContainerNetworkPolicyDisabledParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
