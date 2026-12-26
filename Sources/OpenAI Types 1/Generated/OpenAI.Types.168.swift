public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAI.AwsExternalKeyParams.TypeValue
        public var roleArn: String
        public var kmsArn: String
        public var externalId: String
        public var purpose: OpenAI.AwsExternalKeyParams.Purpose?

        public init(name: String, roleArn: String, kmsArn: String, externalId: String, purpose: OpenAI.AwsExternalKeyParams.Purpose? = nil) {
            self.name = name
            self.roleArn = roleArn
            self.kmsArn = kmsArn
            self.externalId = externalId
            self.purpose = purpose
            self.type = .aws
        }

        private init(name: String, type: OpenAI.AwsExternalKeyParams.TypeValue, roleArn: String, kmsArn: String, externalId: String, purpose: OpenAI.AwsExternalKeyParams.Purpose?) {
            self.name = name
            self.type = type
            self.roleArn = roleArn
            self.kmsArn = kmsArn
            self.externalId = externalId
            self.purpose = purpose
        }
    }
}

extension OpenAI.AwsExternalKeyParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AwsExternalKeyParams.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ekm": .ekm
            case "psp_decryption": .pspDecryption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ekm: "ekm"
        case .pspDecryption: "psp_decryption"
        case .other(let value): value
        }
    }
}

extension OpenAI.AwsExternalKeyParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws
    }
}

extension OpenAI.AwsExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ekm
        case pspDecryption
        case other(String)
    }
}
