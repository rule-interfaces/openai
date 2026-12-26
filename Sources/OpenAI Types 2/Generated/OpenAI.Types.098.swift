public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicyParam: Hashable, Sendable, JSON.Coded {
        public var access: OpenAI.NetworkPolicyParam.Access
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?

        public init(access: OpenAI.NetworkPolicyParam.Access, allowedDomains: [String]? = nil, blockedDomains: [String]? = nil) {
            self.access = access
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
        }
    }
}

extension OpenAI.NetworkPolicyParam.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension OpenAI.NetworkPolicyParam {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case restricted
        case other(String)
    }
}
