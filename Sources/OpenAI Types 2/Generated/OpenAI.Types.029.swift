public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDataRetention: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectDataRetention.Object
        public var type: OpenAI.ProjectDataRetention.TypeValue

        public init(type: OpenAI.ProjectDataRetention.TypeValue) {
            self.type = type
            self.object = .projectDataRetention
        }

        private init(object: OpenAI.ProjectDataRetention.Object, type: OpenAI.ProjectDataRetention.TypeValue) {
            self.object = object
            self.type = type
        }
    }
}

extension OpenAI.ProjectDataRetention.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectDataRetention.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization_default": .organizationDefault
            case "none": .none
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
        case .organizationDefault: "organization_default"
        case .none: "none"
        case .zeroDataRetention: "zero_data_retention"
        case .modifiedAbuseMonitoring: "modified_abuse_monitoring"
        case .enhancedZeroDataRetention: "enhanced_zero_data_retention"
        case .enhancedModifiedAbuseMonitoring: "enhanced_modified_abuse_monitoring"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectDataRetention {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectDataRetention = "project.data_retention"
    }
}

extension OpenAI.ProjectDataRetention {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organizationDefault
        case none
        case zeroDataRetention
        case modifiedAbuseMonitoring
        case enhancedZeroDataRetention
        case enhancedModifiedAbuseMonitoring
        case other(String)
    }
}
