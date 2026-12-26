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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalStorage: ExternalStorage.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageListResource
            func create(_ request: OpenAIContracts2.Organization.ExternalStorage.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageCreateResource
            func get(externalStorageId: String) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse
            func delete(externalStorageId: String) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageDeletedResource
            func validate(externalStorageId: String) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse
        }
    }
}

extension OpenAIContracts2.Organization.ExternalStorage: HTTP.Interface {}

extension OpenAIContracts2.Organization.ExternalStorage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/external_storage"
        HTTP.Query.form(OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/external_storage"
        HTTP.Body.json(OpenAIContracts2.Organization.ExternalStorage.Request.Create.self)
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/external_storage"
        \.externalStorageId
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/external_storage"
        \.externalStorageId
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/external_storage"
        \.externalStorageId
        "validate"
    }
}

extension OpenAIContracts2.Organization.ExternalStorage {
    public enum Request {}
}

extension OpenAIContracts2.Organization.ExternalStorage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String?
        public var after: String?
        public var order: OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery.Order?
        public var limit: Int64?

        public init(projectId: String? = nil, after: String? = nil, order: OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery.Order? = nil, limit: Int64? = nil) {
            self.projectId = projectId
            self.after = after
            self.order = order
            self.limit = limit
        }
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var provider: OpenAIContracts2.Organization.ExternalStorage.Request.Create.Provider

        public init(projectId: String, provider: OpenAIContracts2.Organization.ExternalStorage.Request.Create.Provider) {
            self.projectId = projectId
            self.provider = provider
        }
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Request.Create.Provider {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("azure") { return .azureExternalStorageProviderParams(try OpenAI.AzureExternalStorageProviderParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gcp") { return .gcpExternalStorageProviderParams(try OpenAI.GcpExternalStorageProviderParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("oci") { return .ociExternalStorageProviderParams(try OpenAI.OciExternalStorageProviderParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("aws") { return .awsExternalStorageProviderParams(try OpenAI.AwsExternalStorageProviderParams.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_endpoint") { return .customEndpointProviderParams(try OpenAI.CustomEndpointProviderParams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsExternalStorageProviderParams(let value): try OpenAI.AwsExternalStorageProviderParams.coder.json(value)
                case .azureExternalStorageProviderParams(let value): try OpenAI.AzureExternalStorageProviderParams.coder.json(value)
                case .gcpExternalStorageProviderParams(let value): try OpenAI.GcpExternalStorageProviderParams.coder.json(value)
                case .ociExternalStorageProviderParams(let value): try OpenAI.OciExternalStorageProviderParams.coder.json(value)
                case .customEndpointProviderParams(let value): try OpenAI.CustomEndpointProviderParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.ExternalStorage.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalStorageProviderParams(OpenAI.AwsExternalStorageProviderParams)
        indirect case azureExternalStorageProviderParams(OpenAI.AzureExternalStorageProviderParams)
        indirect case gcpExternalStorageProviderParams(OpenAI.GcpExternalStorageProviderParams)
        indirect case ociExternalStorageProviderParams(OpenAI.OciExternalStorageProviderParams)
        indirect case customEndpointProviderParams(OpenAI.CustomEndpointProviderParams)
        case other(JSON)
    }
}
