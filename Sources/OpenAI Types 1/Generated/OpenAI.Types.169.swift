public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAI.GcpExternalKeyParams.TypeValue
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
            self.type = .gcp
        }

        private init(
            name: String,
            type: OpenAI.GcpExternalKeyParams.TypeValue,
            workloadIdentityProjectNumber: String,
            workloadIdentityPoolId: String,
            workloadIdentityProviderId: String,
            kmsProjectId: String,
            kmsKeyRingName: String,
            kmsKeyName: String,
            kmsKeyLocation: String,
            audience: String,
            purpose: OpenAI.GcpExternalKeyParams.Purpose?,
            kmsKeyVersion: String?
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

extension OpenAI.GcpExternalKeyParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GcpExternalKeyParams.Purpose {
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

extension OpenAI.GcpExternalKeyParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}

extension OpenAI.GcpExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ekm
        case pspDecryption
        case other(String)
    }
}
