public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedDomains: [String]
        public var domainSecrets: [OpenAI.BetaContainerNetworkPolicyDomainSecretParam]?

        public init(type: String, allowedDomains: [String], domainSecrets: [OpenAI.BetaContainerNetworkPolicyDomainSecretParam]? = nil) {
            self.type = type
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSvgReasoningParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.BetaSvgReasoningParam.Effort?

        public init(effort: OpenAI.BetaSvgReasoningParam.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.BetaSvgReasoningParam {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSkillReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skillId: String
        public var version: String?

        public init(type: String, skillId: String, version: String? = nil) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInlineSkillParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var source: OpenAI.BetaInlineSkillSourceParam

        public init(type: String, name: String, description: String, source: OpenAI.BetaInlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}
