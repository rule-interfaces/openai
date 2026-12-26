public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GcpExternalStorageProviderResponse.TypeValue
        public var bucket: String
        public var workloadIdentityProjectNumber: String
        public var workloadIdentityPoolId: String
        public var workloadIdentityProviderId: String
        public var region: String
        public var audience: String

        public init(bucket: String, workloadIdentityProjectNumber: String, workloadIdentityPoolId: String, workloadIdentityProviderId: String, region: String, audience: String) {
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.region = region
            self.audience = audience
            self.type = .gcp
        }

        private init(
            type: OpenAI.GcpExternalStorageProviderResponse.TypeValue,
            bucket: String,
            workloadIdentityProjectNumber: String,
            workloadIdentityPoolId: String,
            workloadIdentityProviderId: String,
            region: String,
            audience: String
        ) {
            self.type = type
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.region = region
            self.audience = audience
        }
    }
}

extension OpenAI.GcpExternalStorageProviderResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GcpExternalStorageProviderResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}
