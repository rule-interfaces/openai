public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataRetention: DataRetention.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention
            func update(projectId: String, _ request: OpenAIContracts1.Organization.Projects.DataRetention.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention
        }
    }
}

extension OpenAIContracts1.Organization.Projects.DataRetention: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.DataRetention.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "data_retention"
    }
}

extension OpenAIContracts1.Organization.Projects.DataRetention.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "data_retention"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.DataRetention.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.DataRetention {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.DataRetention.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var retentionType: OpenAIContracts1.Organization.Projects.DataRetention.Request.Update.RetentionType

        public init(retentionType: OpenAIContracts1.Organization.Projects.DataRetention.Request.Update.RetentionType) {
            self.retentionType = retentionType
        }
    }
}

extension OpenAIContracts1.Organization.Projects.DataRetention.Request.Update.RetentionType {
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

extension OpenAIContracts1.Organization.Projects.DataRetention.Request.Update {
    public enum RetentionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organizationDefault
        case none
        case zeroDataRetention
        case modifiedAbuseMonitoring
        case enhancedZeroDataRetention
        case enhancedModifiedAbuseMonitoring
        case other(String)
    }
}
