public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExternalKeysResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ExternalKeyResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ExternalKeyResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    public enum V1OrganizationExternalKeysPostRequest: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalKeyParams(OpenAI.AwsExternalKeyParams)
        indirect case gcpExternalKeyParams(OpenAI.GcpExternalKeyParams)
        indirect case azureExternalKeyParams(OpenAI.AzureExternalKeyParams)
        indirect case ociExternalKeyParams(OpenAI.OciExternalKeyParams)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("gcp") { return .gcpExternalKeyParams(try OpenAI.GcpExternalKeyParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("aws") { return .awsExternalKeyParams(try OpenAI.AwsExternalKeyParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("azure") { return .azureExternalKeyParams(try OpenAI.AzureExternalKeyParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("oci") { return .ociExternalKeyParams(try OpenAI.OciExternalKeyParams.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .awsExternalKeyParams(let value): try OpenAI.AwsExternalKeyParams.coder.json(value)
                    case .gcpExternalKeyParams(let value): try OpenAI.GcpExternalKeyParams.coder.json(value)
                    case .azureExternalKeyParams(let value): try OpenAI.AzureExternalKeyParams.coder.json(value)
                    case .ociExternalKeyParams(let value): try OpenAI.OciExternalKeyParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
