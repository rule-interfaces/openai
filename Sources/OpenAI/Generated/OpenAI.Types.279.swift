public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsUsageBucket: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var startTime: Int64
        public var endTime: Int64
        public var results: [OpenAI.DecisionsUsageResult]

        public init(object: String, startTime: Int64, endTime: Int64, results: [OpenAI.DecisionsUsageResult]) {
            self.object = object
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var roleArn: String
        public var kmsArn: String
        public var externalId: String
        public var purpose: OpenAI.AwsExternalKeyParams.Purpose?

        public init(name: String, type: String, roleArn: String, kmsArn: String, externalId: String, purpose: OpenAI.AwsExternalKeyParams.Purpose? = nil) {
            self.name = name
            self.type = type
            self.roleArn = roleArn
            self.kmsArn = kmsArn
            self.externalId = externalId
            self.purpose = purpose
        }
    }
}

extension OpenAI.AwsExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ekm
        case pspDecryption
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ekm": .ekm
                case "psp_decryption": .pspDecryption
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ekm: "ekm"
            case .pspDecryption: "psp_decryption"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var workloadIdentityProjectNumber: String
        public var workloadIdentityPoolId: String
        public var workloadIdentityProviderId: String
        public var kmsProjectId: String
        public var kmsKeyRingName: String
        public var kmsKeyName: String
        public var kmsKeyLocation: String
        public var audience: String
        public var purpose: OpenAI.GcpExternalKeyParams.Purpose?
        public var kmsKeyVersion: String?

        public init(
            name: String,
            type: String,
            workloadIdentityProjectNumber: String,
            workloadIdentityPoolId: String,
            workloadIdentityProviderId: String,
            kmsProjectId: String,
            kmsKeyRingName: String,
            kmsKeyName: String,
            kmsKeyLocation: String,
            audience: String,
            purpose: OpenAI.GcpExternalKeyParams.Purpose? = nil,
            kmsKeyVersion: String? = nil
        ) {
            self.name = name
            self.type = type
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.kmsProjectId = kmsProjectId
            self.kmsKeyRingName = kmsKeyRingName
            self.kmsKeyName = kmsKeyName
            self.kmsKeyLocation = kmsKeyLocation
            self.audience = audience
            self.purpose = purpose
            self.kmsKeyVersion = kmsKeyVersion
        }
    }
}

extension OpenAI.GcpExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ekm
        case pspDecryption
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "ekm": .ekm
                case "psp_decryption": .pspDecryption
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ekm: "ekm"
            case .pspDecryption: "psp_decryption"
            case .other(let value): value
            }
        }
    }
}
