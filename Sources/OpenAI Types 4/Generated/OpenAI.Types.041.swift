public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum V1OrganizationExternalKeysPostRequest: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalKeyParams(OpenAI.AwsExternalKeyParams)
        indirect case gcpExternalKeyParams(OpenAI.GcpExternalKeyParams)
        indirect case azureExternalKeyParams(OpenAI.AzureExternalKeyParams)
        indirect case ociExternalKeyParams(OpenAI.OciExternalKeyParams)
        case other(JSON)
    }
}

extension OpenAI.V1OrganizationExternalKeysPostRequest {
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
