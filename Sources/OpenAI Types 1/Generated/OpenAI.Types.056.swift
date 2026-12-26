public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalKeyResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var type: String
        public var name: String
        public var apiProjectIds: [String]
        public var workspaceId: String
        public var createdAt: Int64
        public var purpose: OpenAI.ExternalKeyResource.Purpose?
        public var roleArn: String?
        public var externalId: String?
        public var kmsArn: String?
        public var workloadIdentityProjectNumber: String?
        public var workloadIdentityPoolId: String?
        public var workloadIdentityProviderId: String?
        public var audience: String?
        public var kmsProjectId: String?
        public var kmsKeyRingName: String?
        public var kmsKeyName: String?
        public var kmsKeyLocation: String?
        public var kmsKeyVersion: String?
        public var region: String?
        public var vaultOcid: String?
        public var keyOcid: String?
        public var keyVersionOcid: String?
        public var tenantId: String?
        public var vaultUri: String?
        public var keyName: String?
        public var keyVersion: String?

        public init(
            object: String,
            id: String,
            type: String,
            name: String,
            apiProjectIds: [String],
            workspaceId: String,
            createdAt: Int64,
            purpose: OpenAI.ExternalKeyResource.Purpose? = nil,
            roleArn: String? = nil,
            externalId: String? = nil,
            kmsArn: String? = nil,
            workloadIdentityProjectNumber: String? = nil,
            workloadIdentityPoolId: String? = nil,
            workloadIdentityProviderId: String? = nil,
            audience: String? = nil,
            kmsProjectId: String? = nil,
            kmsKeyRingName: String? = nil,
            kmsKeyName: String? = nil,
            kmsKeyLocation: String? = nil,
            kmsKeyVersion: String? = nil,
            region: String? = nil,
            vaultOcid: String? = nil,
            keyOcid: String? = nil,
            keyVersionOcid: String? = nil,
            tenantId: String? = nil,
            vaultUri: String? = nil,
            keyName: String? = nil,
            keyVersion: String? = nil
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.name = name
            self.apiProjectIds = apiProjectIds
            self.workspaceId = workspaceId
            self.createdAt = createdAt
            self.purpose = purpose
            self.roleArn = roleArn
            self.externalId = externalId
            self.kmsArn = kmsArn
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.audience = audience
            self.kmsProjectId = kmsProjectId
            self.kmsKeyRingName = kmsKeyRingName
            self.kmsKeyName = kmsKeyName
            self.kmsKeyLocation = kmsKeyLocation
            self.kmsKeyVersion = kmsKeyVersion
            self.region = region
            self.vaultOcid = vaultOcid
            self.keyOcid = keyOcid
            self.keyVersionOcid = keyVersionOcid
            self.tenantId = tenantId
            self.vaultUri = vaultUri
            self.keyName = keyName
            self.keyVersion = keyVersion
        }
    }
}

extension OpenAI.ExternalKeyResource.Purpose {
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

extension OpenAI.ExternalKeyResource {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ekm
        case pspDecryption
        case other(String)
    }
}
