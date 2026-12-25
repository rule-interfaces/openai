public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var packages: OpenAI.EnvironmentPackagesResource
        public var network: OpenAI.NetworkPolicyResource
        public var desktop: OpenAI.DesktopResource
        public var capabilityDirectories: [String]
        public var skills: [OpenAI.HostedSkillResource]
        public var plugins: [OpenAI.HostedPluginResourceInline]
        public var files: [OpenAI.HostedEnvironmentFileResource]
        public var containerSize: OpenAI.EnvironmentResourceOpenaiHosted.ContainerSize?

        public init(
            type: String,
            id: String,
            packages: OpenAI.EnvironmentPackagesResource,
            network: OpenAI.NetworkPolicyResource,
            desktop: OpenAI.DesktopResource,
            capabilityDirectories: [String],
            skills: [OpenAI.HostedSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline],
            files: [OpenAI.HostedEnvironmentFileResource],
            containerSize: OpenAI.EnvironmentResourceOpenaiHosted.ContainerSize? = nil
        ) {
            self.type = type
            self.id = id
            self.packages = packages
            self.network = network
            self.desktop = desktop
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.containerSize = containerSize
        }
    }
}

extension OpenAI.EnvironmentResourceOpenaiHosted {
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
