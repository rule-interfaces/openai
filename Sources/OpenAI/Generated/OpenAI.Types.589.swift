public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environmentId: String?
        public var environmentTemplateId: String?
        public var containerSize: OpenAI.AutomationEnvironmentResourceOpenaiHosted.ContainerSize?
        public var packages: OpenAI.EnvironmentPackagesResource?
        public var network: OpenAI.NetworkPolicyResource?
        public var desktop: OpenAI.DesktopResource?
        public var capabilityDirectories: [String]?
        public var skills: [OpenAI.HostedTemplateSkillResource]?
        public var plugins: [OpenAI.HostedPluginResourceInline]?
        public var files: [OpenAI.HostedTemplateFileResource]?

        public init(
            type: String,
            environmentId: String? = nil,
            environmentTemplateId: String? = nil,
            containerSize: OpenAI.AutomationEnvironmentResourceOpenaiHosted.ContainerSize? = nil,
            packages: OpenAI.EnvironmentPackagesResource? = nil,
            network: OpenAI.NetworkPolicyResource? = nil,
            desktop: OpenAI.DesktopResource? = nil,
            capabilityDirectories: [String]? = nil,
            skills: [OpenAI.HostedTemplateSkillResource]? = nil,
            plugins: [OpenAI.HostedPluginResourceInline]? = nil,
            files: [OpenAI.HostedTemplateFileResource]? = nil
        ) {
            self.type = type
            self.environmentId = environmentId
            self.environmentTemplateId = environmentTemplateId
            self.containerSize = containerSize
            self.packages = packages
            self.network = network
            self.desktop = desktop
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
        }
    }
}

extension OpenAI.AutomationEnvironmentResourceOpenaiHosted {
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
