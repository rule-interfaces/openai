public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveHostedShellNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveHostedShellNetworkPolicyAllowlistParam.TypeValue
        public var allowedDomains: [String]

        public init(allowedDomains: [String]) {
            self.allowedDomains = allowedDomains
            self.type = .allowlist
        }

        private init(type: OpenAI.LiveHostedShellNetworkPolicyAllowlistParam.TypeValue, allowedDomains: [String]) {
            self.type = type
            self.allowedDomains = allowedDomains
        }
    }
}

extension OpenAI.LiveHostedShellNetworkPolicyAllowlistParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveHostedShellNetworkPolicyAllowlistParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}
