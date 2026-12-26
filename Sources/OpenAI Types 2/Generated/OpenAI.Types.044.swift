public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceTierSettingsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectServiceTierSettingsResource.Object
        public var `default`: OpenAI.ProjectServiceTierSettingsResource.Default
        public var enabledTiers: OpenAI.ProjectServiceTierSettingsResource.EnabledTiers

        public init(default: OpenAI.ProjectServiceTierSettingsResource.Default, enabledTiers: OpenAI.ProjectServiceTierSettingsResource.EnabledTiers) {
            self.`default` = `default`
            self.enabledTiers = enabledTiers
            self.object = .projectServiceTierSettings
        }

        private init(
            object: OpenAI.ProjectServiceTierSettingsResource.Object,
            default: OpenAI.ProjectServiceTierSettingsResource.Default,
            enabledTiers: OpenAI.ProjectServiceTierSettingsResource.EnabledTiers
        ) {
            self.object = object
            self.`default` = `default`
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAI.ProjectServiceTierSettingsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectServiceTierSettingsResource.Default {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "fast": .fast
            case "scale": .scale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .fast: "fast"
        case .scale: "scale"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectServiceTierSettingsResource.EnabledTiers.List {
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

extension OpenAI.ProjectServiceTierSettingsResource.EnabledTiers {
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

extension OpenAI.ProjectServiceTierSettingsResource.EnabledTiers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flex
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAI.ProjectServiceTierSettingsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectServiceTierSettings = "project.service_tier_settings"
    }
}

extension OpenAI.ProjectServiceTierSettingsResource {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case fast
        case scale
        case other(String)
    }
}

extension OpenAI.ProjectServiceTierSettingsResource {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.ProjectServiceTierSettingsResource.EnabledTiers.List])
        case other(JSON)
    }
}
