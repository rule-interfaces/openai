public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OciExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.OciExternalStorageProviderParams.TypeValue
        public var tenancyOcid: String
        public var region: String
        public var bucket: String

        public init(tenancyOcid: String, region: String, bucket: String) {
            self.tenancyOcid = tenancyOcid
            self.region = region
            self.bucket = bucket
            self.type = .oci
        }

        private init(type: OpenAI.OciExternalStorageProviderParams.TypeValue, tenancyOcid: String, region: String, bucket: String) {
            self.type = type
            self.tenancyOcid = tenancyOcid
            self.region = region
            self.bucket = bucket
        }
    }
}

extension OpenAI.OciExternalStorageProviderParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.OciExternalStorageProviderParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oci
    }
}
