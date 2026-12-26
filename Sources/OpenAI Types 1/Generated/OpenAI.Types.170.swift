public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAI.AzureExternalKeyParams.TypeValue
        public var tenantId: String
        public var vaultUri: String
        public var keyName: String
        public var purpose: OpenAI.AzureExternalKeyParams.Purpose?
        public var keyVersion: String?

        public init(name: String, tenantId: String, vaultUri: String, keyName: String, purpose: OpenAI.AzureExternalKeyParams.Purpose? = nil, keyVersion: String? = nil) {
            self.name = name
            self.tenantId = tenantId
            self.vaultUri = vaultUri
            self.keyName = keyName
            self.purpose = purpose
            self.keyVersion = keyVersion
            self.type = .azure
        }

        private init(
            name: String,
            type: OpenAI.AzureExternalKeyParams.TypeValue,
            tenantId: String,
            vaultUri: String,
            keyName: String,
            purpose: OpenAI.AzureExternalKeyParams.Purpose?,
            keyVersion: String?
        ) {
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

extension OpenAI.AzureExternalKeyParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AzureExternalKeyParams.Purpose {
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

extension OpenAI.AzureExternalKeyParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}

extension OpenAI.AzureExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ekm
        case pspDecryption
        case other(String)
    }
}
