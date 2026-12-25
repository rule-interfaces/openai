public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var tenantId: String
        public var vaultUri: String
        public var keyName: String
        public var purpose: OpenAI.AzureExternalKeyParams.Purpose?
        public var keyVersion: String?

        public init(name: String, type: String, tenantId: String, vaultUri: String, keyName: String, purpose: OpenAI.AzureExternalKeyParams.Purpose? = nil, keyVersion: String? = nil) {
            self.name = name
            self.type = type
            self.tenantId = tenantId
            self.vaultUri = vaultUri
            self.keyName = keyName
            self.purpose = purpose
            self.keyVersion = keyVersion
        }
    }
}

extension OpenAI.AzureExternalKeyParams {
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
    public struct OciExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var region: String
        public var vaultOcid: String
        public var keyOcid: String
        public var purpose: OpenAI.OciExternalKeyParams.Purpose?
        public var keyVersionOcid: String?

        public init(name: String, type: String, region: String, vaultOcid: String, keyOcid: String, purpose: OpenAI.OciExternalKeyParams.Purpose? = nil, keyVersionOcid: String? = nil) {
            self.name = name
            self.type = type
            self.region = region
            self.vaultOcid = vaultOcid
            self.keyOcid = keyOcid
            self.purpose = purpose
            self.keyVersionOcid = keyVersionOcid
        }
    }
}

extension OpenAI.OciExternalKeyParams {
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
