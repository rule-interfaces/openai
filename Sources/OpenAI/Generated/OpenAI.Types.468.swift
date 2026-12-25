public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchLocationParam: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var packages: OpenAI.EnvironmentPackagesResource
        public var containerSize: OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize?
        public var network: OpenAI.NetworkPolicyResource?
        public var desktop: OpenAI.DesktopResource?
        public var skills: [OpenAI.AgentEnvironmentSkillResourceSkillReference]?
        public var setupCommands: [OpenAI.SetupCommandResource]?

        public init(
            type: String,
            packages: OpenAI.EnvironmentPackagesResource,
            containerSize: OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize? = nil,
            network: OpenAI.NetworkPolicyResource? = nil,
            desktop: OpenAI.DesktopResource? = nil,
            skills: [OpenAI.AgentEnvironmentSkillResourceSkillReference]? = nil,
            setupCommands: [OpenAI.SetupCommandResource]? = nil
        ) {
            self.type = type
            self.packages = packages
            self.containerSize = containerSize
            self.network = network
            self.desktop = desktop
            self.skills = skills
            self.setupCommands = setupCommands
        }
    }
}

extension OpenAI.AgentEnvironmentResourceOpenaiHosted {
    public enum ContainerSize: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case small
        case medium
        case large
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "small": .small
                case "medium": .medium
                case "large": .large
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .small: "small"
            case .medium: "medium"
            case .large: "large"
            case .other(let value): value
            }
        }
    }
}
