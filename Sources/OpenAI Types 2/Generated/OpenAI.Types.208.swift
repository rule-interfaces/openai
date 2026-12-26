public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OciExternalKeyParams: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAI.OciExternalKeyParams.TypeValue
        public var region: String
        public var vaultOcid: String
        public var keyOcid: String
        public var purpose: OpenAI.OciExternalKeyParams.Purpose?
        public var keyVersionOcid: String?

        public init(name: String, region: String, vaultOcid: String, keyOcid: String, purpose: OpenAI.OciExternalKeyParams.Purpose? = nil, keyVersionOcid: String? = nil) {
            self.name = name
            self.region = region
            self.vaultOcid = vaultOcid
            self.keyOcid = keyOcid
            self.purpose = purpose
            self.keyVersionOcid = keyVersionOcid
            self.type = .oci
        }

        private init(
            name: String,
            type: OpenAI.OciExternalKeyParams.TypeValue,
            region: String,
            vaultOcid: String,
            keyOcid: String,
            purpose: OpenAI.OciExternalKeyParams.Purpose?,
            keyVersionOcid: String?
        ) {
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

extension OpenAI.OciExternalKeyParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.OciExternalKeyParams.Purpose {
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

extension OpenAI.OciExternalKeyParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oci
    }
}

extension OpenAI.OciExternalKeyParams {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ekm
        case pspDecryption
        case other(String)
    }
}
