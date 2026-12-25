public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEndpointProviderParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpointUrl: String
        public var geography: String?

        public init(type: String, endpointUrl: String, geography: String? = nil) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.geography = geography
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageCreateResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var projectId: String
        public var provider: OpenAI.ExternalStorageCreateResource.Provider
        public var geography: String
        public var status: OpenAI.ExternalStorageCreateResource.Status
        public var createdAt: Int64

        public init(
            object: String,
            id: String,
            projectId: String,
            provider: OpenAI.ExternalStorageCreateResource.Provider,
            geography: String,
            status: OpenAI.ExternalStorageCreateResource.Status,
            createdAt: Int64
        ) {
            self.object = object
            self.id = id
            self.projectId = projectId
            self.provider = provider
            self.geography = geography
            self.status = status
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ExternalStorageCreateResource {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalStorageProviderResponse(OpenAI.AwsExternalStorageProviderResponse)
        indirect case azureExternalStorageProviderResponse(OpenAI.AzureExternalStorageProviderResponse)
        indirect case gcpExternalStorageProviderResponse(OpenAI.GcpExternalStorageProviderResponse)
        indirect case ociExternalStorageProviderResponse(OpenAI.OciExternalStorageProviderResponse)
        indirect case createdCustomEndpointProviderResponse(OpenAI.CreatedCustomEndpointProviderResponse)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("azure") { return .azureExternalStorageProviderResponse(try OpenAI.AzureExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("gcp") { return .gcpExternalStorageProviderResponse(try OpenAI.GcpExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("aws") { return .awsExternalStorageProviderResponse(try OpenAI.AwsExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("oci") { return .ociExternalStorageProviderResponse(try OpenAI.OciExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_endpoint") {
                        return .createdCustomEndpointProviderResponse(try OpenAI.CreatedCustomEndpointProviderResponse.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .awsExternalStorageProviderResponse(let value): try OpenAI.AwsExternalStorageProviderResponse.coder.json(value)
                    case .azureExternalStorageProviderResponse(let value): try OpenAI.AzureExternalStorageProviderResponse.coder.json(value)
                    case .gcpExternalStorageProviderResponse(let value): try OpenAI.GcpExternalStorageProviderResponse.coder.json(value)
                    case .ociExternalStorageProviderResponse(let value): try OpenAI.OciExternalStorageProviderResponse.coder.json(value)
                    case .createdCustomEndpointProviderResponse(let value): try OpenAI.CreatedCustomEndpointProviderResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ExternalStorageCreateResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case validated
        case degraded
        case unhealthy
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "validated": .validated
                case "degraded": .degraded
                case "unhealthy": .unhealthy
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .validated: "validated"
            case .degraded: "degraded"
            case .unhealthy: "unhealthy"
            case .other(let value): value
            }
        }
    }
}
