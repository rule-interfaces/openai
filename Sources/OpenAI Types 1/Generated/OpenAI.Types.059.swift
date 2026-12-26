public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AwsExternalStorageProviderParams.TypeValue
        public var bucket: String
        public var roleArn: String

        public init(bucket: String, roleArn: String) {
            self.bucket = bucket
            self.roleArn = roleArn
            self.type = .aws
        }

        private init(type: OpenAI.AwsExternalStorageProviderParams.TypeValue, bucket: String, roleArn: String) {
            self.type = type
            self.bucket = bucket
            self.roleArn = roleArn
        }
    }
}

extension OpenAI.AwsExternalStorageProviderParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AwsExternalStorageProviderParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws
    }
}
