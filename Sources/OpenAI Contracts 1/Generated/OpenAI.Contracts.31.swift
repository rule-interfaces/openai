public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var apiKeys: OpenAIContracts1.Organization.Projects.ApiKeys { get }
            var certificates: OpenAIContracts1.Organization.Projects.Certificates { get }
            var dataRetention: OpenAIContracts1.Organization.Projects.DataRetention { get }
            var groups: OpenAIContracts1.Organization.Projects.Groups { get }
            var hostedToolPermissions: OpenAIContracts1.Organization.Projects.HostedToolPermissions { get }
            var modelPermissions: OpenAIContracts1.Organization.Projects.ModelPermissions { get }
            var rateLimits: OpenAIContracts1.Organization.Projects.RateLimits { get }
            var serviceAccounts: OpenAIContracts1.Organization.Projects.ServiceAccounts { get }
            var spendAlerts: OpenAIContracts1.Organization.Projects.SpendAlerts { get }
            var users: OpenAIContracts1.Organization.Projects.Users { get }
            var textWatermarking: OpenAIContracts1.Organization.Projects.TextWatermarking { get }
            var spendLimit: OpenAIContracts1.Organization.Projects.SpendLimit { get }
            var apiKeyExpiryPolicy: OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy { get }
            var serviceTierSettings: OpenAIContracts1.Organization.Projects.ServiceTierSettings { get }
            var health: OpenAIContracts1.Organization.Projects.Health { get }
            func list(_ query: OpenAIContracts1.Organization.Projects.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectListResponse
            func create(_ request: OpenAIContracts1.Organization.Projects.Request.Create) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.Project>
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.Project
            func update(projectId: String, _ request: OpenAIContracts1.Organization.Projects.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Project
            func archive(projectId: String) async throws(OpenAI.Failure) -> OpenAI.Project
        }
    }
}

extension OpenAIContracts1.Organization.Projects: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OpenAI.Project.Codec>>, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OpenAI.Project.coder)), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts1.Organization.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
    }
}

extension OpenAIContracts1.Organization.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "archive"
    }
}

extension OpenAIContracts1.Organization.Projects {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var includeArchived: Bool?

        public init(limit: Int64? = nil, after: String? = nil, includeArchived: Bool? = nil) {
            self.limit = limit
            self.after = after
            self.includeArchived = includeArchived
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var geography: String?
        public var residency: OpenAIContracts1.Organization.Projects.Request.Create.Residency?
        public var externalKeyId: String?

        public init(name: String, geography: String? = nil, residency: OpenAIContracts1.Organization.Projects.Request.Create.Residency? = nil, externalKeyId: String? = nil) {
            self.name = name
            self.geography = geography
            self.residency = residency
            self.externalKeyId = externalKeyId
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accessPrograms: OpenAI.UpdateProjectAccessProgramsParam?
        public var name: String?
        public var externalKeyId: String?
        public var geography: String?

        public init(accessPrograms: OpenAI.UpdateProjectAccessProgramsParam? = nil, name: String? = nil, externalKeyId: String? = nil, geography: String? = nil) {
            self.accessPrograms = accessPrograms
            self.name = name
            self.externalKeyId = externalKeyId
            self.geography = geography
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Request.Create.Residency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "US_STORAGE_PROCESSING": .usStorageProcessing
            case "EU_STORAGE_PROCESSING": .euStorageProcessing
            case "JP_STORAGE": .jpStorage
            case "JP_STORAGE_PROCESSING": .jpStorageProcessing
            case "KR_STORAGE": .krStorage
            case "CA_STORAGE": .caStorage
            case "SG_STORAGE": .sgStorage
            case "IN_STORAGE": .inStorage
            case "IN_STORAGE_PROCESSING": .inStorageProcessing
            case "AU_STORAGE": .auStorage
            case "AU_STORAGE_PROCESSING": .auStorageProcessing
            case "GB_STORAGE": .gbStorage
            case "AE_STORAGE": .aeStorage
            case "AE_STORAGE_PROCESSING": .aeStorageProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .usStorageProcessing: "US_STORAGE_PROCESSING"
        case .euStorageProcessing: "EU_STORAGE_PROCESSING"
        case .jpStorage: "JP_STORAGE"
        case .jpStorageProcessing: "JP_STORAGE_PROCESSING"
        case .krStorage: "KR_STORAGE"
        case .caStorage: "CA_STORAGE"
        case .sgStorage: "SG_STORAGE"
        case .inStorage: "IN_STORAGE"
        case .inStorageProcessing: "IN_STORAGE_PROCESSING"
        case .auStorage: "AU_STORAGE"
        case .auStorageProcessing: "AU_STORAGE_PROCESSING"
        case .gbStorage: "GB_STORAGE"
        case .aeStorage: "AE_STORAGE"
        case .aeStorageProcessing: "AE_STORAGE_PROCESSING"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Request.Create {
    public enum Residency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case usStorageProcessing
        case euStorageProcessing
        case jpStorage
        case jpStorageProcessing
        case krStorage
        case caStorage
        case sgStorage
        case inStorage
        case inStorageProcessing
        case auStorage
        case auStorageProcessing
        case gbStorage
        case aeStorage
        case aeStorageProcessing
        case other(String)
    }
}
