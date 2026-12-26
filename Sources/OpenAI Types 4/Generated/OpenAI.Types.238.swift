public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationEnvironmentResourceOpenaiHosted.TypeValue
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
            self.type = .openaiHosted
        }

        private init(
            type: OpenAI.AutomationEnvironmentResourceOpenaiHosted.TypeValue,
            environmentId: String?,
            environmentTemplateId: String?,
            containerSize: OpenAI.AutomationEnvironmentResourceOpenaiHosted.ContainerSize?,
            packages: OpenAI.EnvironmentPackagesResource?,
            network: OpenAI.NetworkPolicyResource?,
            desktop: OpenAI.DesktopResource?,
            capabilityDirectories: [String]?,
            skills: [OpenAI.HostedTemplateSkillResource]?,
            plugins: [OpenAI.HostedPluginResourceInline]?,
            files: [OpenAI.HostedTemplateFileResource]?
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

extension OpenAI.AutomationEnvironmentResourceOpenaiHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationEnvironmentResourceOpenaiHosted.ContainerSize {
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

extension OpenAI.AutomationEnvironmentResourceOpenaiHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiHosted = "openai_hosted"
    }
}

extension OpenAI.AutomationEnvironmentResourceOpenaiHosted {
    public enum ContainerSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}
