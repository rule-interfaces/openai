public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveContainerNetworkPolicyDisabledParam.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenAI.LiveContainerNetworkPolicyDisabledParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveContainerNetworkPolicyDisabledParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveContainerNetworkPolicyDisabledParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
