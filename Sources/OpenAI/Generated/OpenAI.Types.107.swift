public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var projectId: String
        public var provider: OpenAI.ExternalStorageResponse.Provider
        public var geography: String
        public var status: OpenAI.ExternalStorageResponse.Status
        public var createdAt: Int64

        public init(
            object: String,
            id: String,
            projectId: String,
            provider: OpenAI.ExternalStorageResponse.Provider,
            geography: String,
            status: OpenAI.ExternalStorageResponse.Status,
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

extension OpenAI.ExternalStorageResponse {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalStorageProviderResponse(OpenAI.AwsExternalStorageProviderResponse)
        indirect case azureExternalStorageProviderResponse(OpenAI.AzureExternalStorageProviderResponse)
        indirect case gcpExternalStorageProviderResponse(OpenAI.GcpExternalStorageProviderResponse)
        indirect case ociExternalStorageProviderResponse(OpenAI.OciExternalStorageProviderResponse)
        indirect case customEndpointProviderResponse(OpenAI.CustomEndpointProviderResponse)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("azure") { return .azureExternalStorageProviderResponse(try OpenAI.AzureExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("gcp") { return .gcpExternalStorageProviderResponse(try OpenAI.GcpExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("aws") { return .awsExternalStorageProviderResponse(try OpenAI.AwsExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("oci") { return .ociExternalStorageProviderResponse(try OpenAI.OciExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_endpoint") { return .customEndpointProviderResponse(try OpenAI.CustomEndpointProviderResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .awsExternalStorageProviderResponse(let value): try OpenAI.AwsExternalStorageProviderResponse.coder.json(value)
                    case .azureExternalStorageProviderResponse(let value): try OpenAI.AzureExternalStorageProviderResponse.coder.json(value)
                    case .gcpExternalStorageProviderResponse(let value): try OpenAI.GcpExternalStorageProviderResponse.coder.json(value)
                    case .ociExternalStorageProviderResponse(let value): try OpenAI.OciExternalStorageProviderResponse.coder.json(value)
                    case .customEndpointProviderResponse(let value): try OpenAI.CustomEndpointProviderResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ExternalStorageResponse {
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
