public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceTierSettings: ServiceTierSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource
            func update(_ request: OpenAI.API.Organization.ServiceTierSettings.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource
        }
    }
}

extension OpenAI.API.Organization.ServiceTierSettings: HTTP.Interface {}

extension OpenAI.API.Organization.ServiceTierSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/service_tier_settings"
    }
}

extension OpenAI.API.Organization.ServiceTierSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/service_tier_settings"
        HTTP.Body.json(OpenAI.API.Organization.ServiceTierSettings.Request.Update.self)
    }
}

extension OpenAI.API.Organization.ServiceTierSettings {
    public enum Request {}
}

extension OpenAI.API.Organization.ServiceTierSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabledTiers: OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers

        public init(enabledTiers: OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers) {
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers {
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

extension OpenAI.API.Organization.ServiceTierSettings.Request.Update {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .all(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
