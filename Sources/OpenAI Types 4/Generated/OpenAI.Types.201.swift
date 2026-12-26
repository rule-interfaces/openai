public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EnvironmentResourceOpenaiHosted.TypeValue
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
            self.id = id
            self.packages = packages
            self.network = network
            self.desktop = desktop
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.containerSize = containerSize
            self.type = .openaiHosted
        }

        private init(
            type: OpenAI.EnvironmentResourceOpenaiHosted.TypeValue,
            id: String,
            packages: OpenAI.EnvironmentPackagesResource,
            network: OpenAI.NetworkPolicyResource,
            desktop: OpenAI.DesktopResource,
            capabilityDirectories: [String],
            skills: [OpenAI.HostedSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline],
            files: [OpenAI.HostedEnvironmentFileResource],
            containerSize: OpenAI.EnvironmentResourceOpenaiHosted.ContainerSize?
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

extension OpenAI.EnvironmentResourceOpenaiHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentResourceOpenaiHosted.ContainerSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "small": .small
            case "medium": .medium
            case "large": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .small: "small"
        case .medium: "medium"
        case .large: "large"
        case .other(let value): value
        }
    }
}

extension OpenAI.EnvironmentResourceOpenaiHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiHosted = "openai_hosted"
    }
}

extension OpenAI.EnvironmentResourceOpenaiHosted {
    public enum ContainerSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}
