public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GcpExternalStorageProviderParams.TypeValue
        public var bucket: String
        public var workloadIdentityProjectNumber: String
        public var workloadIdentityPoolId: String
        public var workloadIdentityProviderId: String

        public init(bucket: String, workloadIdentityProjectNumber: String, workloadIdentityPoolId: String, workloadIdentityProviderId: String) {
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.type = .gcp
        }

        private init(
            type: OpenAI.GcpExternalStorageProviderParams.TypeValue,
            bucket: String,
            workloadIdentityProjectNumber: String,
            workloadIdentityPoolId: String,
            workloadIdentityProviderId: String
        ) {
            self.type = type
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
        }
    }
}

extension OpenAI.GcpExternalStorageProviderParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GcpExternalStorageProviderParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}
