public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextWatermarking: TextWatermarking.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource
            func update(projectId: String, _ request: OpenAI.API.Organization.Projects.TextWatermarking.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource
        }
    }
}

extension OpenAI.API.Organization.Projects.TextWatermarking: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.TextWatermarking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "text_watermarking"
    }
}

extension OpenAI.API.Organization.Projects.TextWatermarking.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "text_watermarking"
        HTTP.Body.json(OpenAI.API.Organization.Projects.TextWatermarking.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.TextWatermarking {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.TextWatermarking.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabledModelIds: [String]?
        public var source: OpenAI.API.Organization.Projects.TextWatermarking.Request.Update.Source?

        public init(enabledModelIds: [String]? = nil, source: OpenAI.API.Organization.Projects.TextWatermarking.Request.Update.Source? = nil) {
            self.enabledModelIds = enabledModelIds
            self.source = source
        }
    }
}

extension OpenAI.API.Organization.Projects.TextWatermarking.Request.Update {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case organizationDefault
        case projectOverride
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "organization_default": .organizationDefault
                case "project_override": .projectOverride
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .organizationDefault: "organization_default"
            case .projectOverride: "project_override"
            case .other(let value): value
            }
        }
    }
}
