public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AwsExternalStorageProviderResponse.TypeValue
        public var accountId: String
        public var region: String
        public var bucket: String
        public var roleArn: String
        public var externalId: String

        public init(accountId: String, region: String, bucket: String, roleArn: String, externalId: String) {
            self.accountId = accountId
            self.region = region
            self.bucket = bucket
            self.roleArn = roleArn
            self.externalId = externalId
            self.type = .aws
        }

        private init(type: OpenAI.AwsExternalStorageProviderResponse.TypeValue, accountId: String, region: String, bucket: String, roleArn: String, externalId: String) {
            self.type = type
            self.accountId = accountId
            self.region = region
            self.bucket = bucket
            self.roleArn = roleArn
            self.externalId = externalId
        }
    }
}

extension OpenAI.AwsExternalStorageProviderResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AwsExternalStorageProviderResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws
    }
}
