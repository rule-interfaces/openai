public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationServiceTierSettingsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationServiceTierSettingsResource.Object
        public var enabledTiers: OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers

        public init(enabledTiers: OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers) {
            self.enabledTiers = enabledTiers
            self.object = .organizationServiceTierSettings
        }

        private init(object: OpenAI.OrganizationServiceTierSettingsResource.Object, enabledTiers: OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers) {
            self.object = object
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flex": .flex
            case "fast": .fast
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flex: "flex"
        case .fast: "fast"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers {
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

extension OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flex
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationServiceTierSettings = "organization.service_tier_settings"
    }
}

extension OpenAI.OrganizationServiceTierSettingsResource {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.OrganizationServiceTierSettingsResource.EnabledTiers.List])
        case other(JSON)
    }
}
