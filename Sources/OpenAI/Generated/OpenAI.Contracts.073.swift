public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var apiKeys: OpenAI.API.Organization.Projects.ApiKeys { get }
            var certificates: OpenAI.API.Organization.Projects.Certificates { get }
            var dataRetention: OpenAI.API.Organization.Projects.DataRetention { get }
            var groups: OpenAI.API.Organization.Projects.Groups { get }
            var hostedToolPermissions: OpenAI.API.Organization.Projects.HostedToolPermissions { get }
            var modelPermissions: OpenAI.API.Organization.Projects.ModelPermissions { get }
            var rateLimits: OpenAI.API.Organization.Projects.RateLimits { get }
            var serviceAccounts: OpenAI.API.Organization.Projects.ServiceAccounts { get }
            var spendAlerts: OpenAI.API.Organization.Projects.SpendAlerts { get }
            var users: OpenAI.API.Organization.Projects.Users { get }
            var textWatermarking: OpenAI.API.Organization.Projects.TextWatermarking { get }
            var spendLimit: OpenAI.API.Organization.Projects.SpendLimit { get }
            var apiKeyExpiryPolicy: OpenAI.API.Organization.Projects.ApiKeyExpiryPolicy { get }
            var serviceTierSettings: OpenAI.API.Organization.Projects.ServiceTierSettings { get }
            var health: OpenAI.API.Organization.Projects.Health { get }
            func list(_ query: OpenAI.API.Organization.Projects.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectListResponse
            func create(_ request: OpenAI.API.Organization.Projects.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Project
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.Project
            func update(projectId: String, _ request: OpenAI.API.Organization.Projects.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Project
            func archive(projectId: String) async throws(OpenAI.Failure) -> OpenAI.Project
        }
    }
}

extension OpenAI.API.Organization.Projects: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        HTTP.Query.form(OpenAI.API.Organization.Projects.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        HTTP.Body.json(OpenAI.API.Organization.Projects.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
    }
}

extension OpenAI.API.Organization.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        HTTP.Body.json(OpenAI.API.Organization.Projects.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "archive"
    }
}

extension OpenAI.API.Organization.Projects {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.Request {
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

extension OpenAI.API.Organization.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var geography: String?
        public var residency: OpenAI.API.Organization.Projects.Request.Create.Residency?
        public var externalKeyId: String?

        public init(name: String, geography: String? = nil, residency: OpenAI.API.Organization.Projects.Request.Create.Residency? = nil, externalKeyId: String? = nil) {
            self.name = name
            self.geography = geography
            self.residency = residency
            self.externalKeyId = externalKeyId
        }
    }
}

extension OpenAI.API.Organization.Projects.Request {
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

extension OpenAI.API.Organization.Projects.Request.Create {
    public enum Residency: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gLOBAL
        case uSSTORAGEPROCESSING
        case eUSTORAGEPROCESSING
        case jPSTORAGE
        case jPSTORAGEPROCESSING
        case kRSTORAGE
        case cASTORAGE
        case sGSTORAGE
        case iNSTORAGE
        case iNSTORAGEPROCESSING
        case aUSTORAGE
        case aUSTORAGEPROCESSING
        case gBSTORAGE
        case aESTORAGE
        case aESTORAGEPROCESSING
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "GLOBAL": .gLOBAL
                case "US_STORAGE_PROCESSING": .uSSTORAGEPROCESSING
                case "EU_STORAGE_PROCESSING": .eUSTORAGEPROCESSING
                case "JP_STORAGE": .jPSTORAGE
                case "JP_STORAGE_PROCESSING": .jPSTORAGEPROCESSING
                case "KR_STORAGE": .kRSTORAGE
                case "CA_STORAGE": .cASTORAGE
                case "SG_STORAGE": .sGSTORAGE
                case "IN_STORAGE": .iNSTORAGE
                case "IN_STORAGE_PROCESSING": .iNSTORAGEPROCESSING
                case "AU_STORAGE": .aUSTORAGE
                case "AU_STORAGE_PROCESSING": .aUSTORAGEPROCESSING
                case "GB_STORAGE": .gBSTORAGE
                case "AE_STORAGE": .aESTORAGE
                case "AE_STORAGE_PROCESSING": .aESTORAGEPROCESSING
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gLOBAL: "GLOBAL"
            case .uSSTORAGEPROCESSING: "US_STORAGE_PROCESSING"
            case .eUSTORAGEPROCESSING: "EU_STORAGE_PROCESSING"
            case .jPSTORAGE: "JP_STORAGE"
            case .jPSTORAGEPROCESSING: "JP_STORAGE_PROCESSING"
            case .kRSTORAGE: "KR_STORAGE"
            case .cASTORAGE: "CA_STORAGE"
            case .sGSTORAGE: "SG_STORAGE"
            case .iNSTORAGE: "IN_STORAGE"
            case .iNSTORAGEPROCESSING: "IN_STORAGE_PROCESSING"
            case .aUSTORAGE: "AU_STORAGE"
            case .aUSTORAGEPROCESSING: "AU_STORAGE_PROCESSING"
            case .gBSTORAGE: "GB_STORAGE"
            case .aESTORAGE: "AE_STORAGE"
            case .aESTORAGEPROCESSING: "AE_STORAGE_PROCESSING"
            case .other(let value): value
            }
        }
    }
}
