public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateExternalKeyResource: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationTextWatermarkingResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var enabledModelIds: [String]

        public init(object: String, enabledModelIds: [String]) {
            self.object = object
            self.enabledModelIds = enabledModelIds
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationServiceTierSettingsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var enabledTiers: OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers

        public init(object: String, enabledTiers: OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers) {
            self.object = object
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case flex
        case fast
        case ultrafast
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "flex": .flex
                case "fast": .fast
                case "ultrafast": .ultrafast
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .flex: "flex"
            case .fast: "fast"
            case .ultrafast: "ultrafast"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .all(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeySettingsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var creation: OpenAI.ApiKeyCreationSettings?

        public init(object: String, creation: OpenAI.ApiKeyCreationSettings? = nil) {
            self.object = object
            self.creation = creation
        }
    }
}
