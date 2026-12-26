public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceTierSettings: ServiceTierSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource
            func update(_ request: OpenAIContracts2.Organization.ServiceTierSettings.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource
        }
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings: HTTP.Interface {}

extension OpenAIContracts2.Organization.ServiceTierSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/service_tier_settings"
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/service_tier_settings"
        HTTP.Body.json(OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings {
    public enum Request {}
}

extension OpenAIContracts2.Organization.ServiceTierSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabledTiers: OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers

        public init(enabledTiers: OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers) {
            self.enabledTiers = enabledTiers
        }
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List {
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

extension OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flex
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAIContracts2.Organization.ServiceTierSettings.Request.Update {
    public enum EnabledTiers: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAIContracts2.Organization.ServiceTierSettings.Request.Update.EnabledTiers.List])
        case other(JSON)
    }
}
