public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimitEmailNotificationChannelParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var recipients: [String]?
        public var subjectPrefix: String?

        public init(type: String, recipients: [String]? = nil, subjectPrefix: String? = nil) {
            self.type = type
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendLimitDeletedResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool

        public init(object: String, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyExpiryPolicyResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var maxExpirySeconds: Int64?
        public var effectiveMaxExpirySeconds: OpenAI.EffectiveApiKeyExpiryLimit?

        public init(object: String, maxExpirySeconds: Int64? = nil, effectiveMaxExpirySeconds: OpenAI.EffectiveApiKeyExpiryLimit? = nil) {
            self.object = object
            self.maxExpirySeconds = maxExpirySeconds
            self.effectiveMaxExpirySeconds = effectiveMaxExpirySeconds
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceTierSettingsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var `default`: OpenAI.ProjectServiceTierSettingsResource.Default
        public var enabledTiers: OpenAI.ProjectServiceTierSettingsResource.EnabledTiers

        public init(object: String, default: OpenAI.ProjectServiceTierSettingsResource.Default, enabledTiers: OpenAI.ProjectServiceTierSettingsResource.EnabledTiers) {
            self.object = object
            self.`default` = `default`
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAI.ProjectServiceTierSettingsResource.EnabledTiers {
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

extension OpenAI.ProjectServiceTierSettingsResource {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case fast
        case scale
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "fast": .fast
                case "scale": .scale
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .fast: "fast"
            case .scale: "scale"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ProjectServiceTierSettingsResource {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.ProjectServiceTierSettingsResource.EnabledTiers.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.ProjectServiceTierSettingsResource.EnabledTiers.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .all(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.ProjectServiceTierSettingsResource.EnabledTiers.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
