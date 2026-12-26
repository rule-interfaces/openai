public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDataRetention: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationDataRetention.Object
        public var type: OpenAI.OrganizationDataRetention.TypeValue

        public init(type: OpenAI.OrganizationDataRetention.TypeValue) {
            self.type = type
            self.object = .organizationDataRetention
        }

        private init(object: OpenAI.OrganizationDataRetention.Object, type: OpenAI.OrganizationDataRetention.TypeValue) {
            self.object = object
            self.type = type
        }
    }
}

extension OpenAI.OrganizationDataRetention.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationDataRetention.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zero_data_retention": .zeroDataRetention
            case "modified_abuse_monitoring": .modifiedAbuseMonitoring
            case "enhanced_zero_data_retention": .enhancedZeroDataRetention
            case "enhanced_modified_abuse_monitoring": .enhancedModifiedAbuseMonitoring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zeroDataRetention: "zero_data_retention"
        case .modifiedAbuseMonitoring: "modified_abuse_monitoring"
        case .enhancedZeroDataRetention: "enhanced_zero_data_retention"
        case .enhancedModifiedAbuseMonitoring: "enhanced_modified_abuse_monitoring"
        case .other(let value): value
        }
    }
}

extension OpenAI.OrganizationDataRetention {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDataRetention = "organization.data_retention"
    }
}

extension OpenAI.OrganizationDataRetention {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zeroDataRetention
        case modifiedAbuseMonitoring
        case enhancedZeroDataRetention
        case enhancedModifiedAbuseMonitoring
        case other(String)
    }
}
