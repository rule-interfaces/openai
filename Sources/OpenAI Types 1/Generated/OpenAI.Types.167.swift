public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleFilters: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]
        public var models: [String]
        public var serviceTiers: [OpenAI.AlertRuleFilters.ServiceTiers]
        public var observabilityTags: [String]

        public init(projectIds: [String], models: [String], serviceTiers: [OpenAI.AlertRuleFilters.ServiceTiers], observabilityTags: [String]) {
            self.projectIds = projectIds
            self.models = models
            self.serviceTiers = serviceTiers
            self.observabilityTags = observabilityTags
        }
    }
}

extension OpenAI.AlertRuleFilters.ServiceTiers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "priority": .priority
            case "flex": .flex
            case "scale": .scale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .priority: "priority"
        case .flex: "flex"
        case .scale: "scale"
        case .other(let value): value
        }
    }
}

extension OpenAI.AlertRuleFilters {
    public enum ServiceTiers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case priority
        case flex
        case scale
        case other(String)
    }
}
