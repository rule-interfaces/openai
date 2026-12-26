public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentParamOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentEnvironmentParamOpenaiHosted.TypeValue
        public var packages: OpenAI.EnvironmentPackagesParam?
        public var setupCommands: [OpenAI.SetupCommandParam]?
        public var network: OpenAI.NetworkPolicyParam?
        public var desktop: OpenAI.DesktopParam?
        public var env: [String: String]?
        public var capabilityDirectories: [String]?
        public var skills: [OpenAI.HostedSkillParam]?
        public var plugins: [OpenAI.HostedPluginParamInline]?
        public var files: [OpenAI.HostedEnvironmentFileParam]?
        public var containerSize: OpenAI.AgentEnvironmentParamOpenaiHosted.ContainerSize?

        public init(
            packages: OpenAI.EnvironmentPackagesParam? = nil,
            setupCommands: [OpenAI.SetupCommandParam]? = nil,
            network: OpenAI.NetworkPolicyParam? = nil,
            desktop: OpenAI.DesktopParam? = nil,
            env: [String: String]? = nil,
            capabilityDirectories: [String]? = nil,
            skills: [OpenAI.HostedSkillParam]? = nil,
            plugins: [OpenAI.HostedPluginParamInline]? = nil,
            files: [OpenAI.HostedEnvironmentFileParam]? = nil,
            containerSize: OpenAI.AgentEnvironmentParamOpenaiHosted.ContainerSize? = nil
        ) {
            self.packages = packages
            self.setupCommands = setupCommands
            self.network = network
            self.desktop = desktop
            self.env = env
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.containerSize = containerSize
            self.type = .openaiHosted
        }

        private init(
            type: OpenAI.AgentEnvironmentParamOpenaiHosted.TypeValue,
            packages: OpenAI.EnvironmentPackagesParam?,
            setupCommands: [OpenAI.SetupCommandParam]?,
            network: OpenAI.NetworkPolicyParam?,
            desktop: OpenAI.DesktopParam?,
            env: [String: String]?,
            capabilityDirectories: [String]?,
            skills: [OpenAI.HostedSkillParam]?,
            plugins: [OpenAI.HostedPluginParamInline]?,
            files: [OpenAI.HostedEnvironmentFileParam]?,
            containerSize: OpenAI.AgentEnvironmentParamOpenaiHosted.ContainerSize?
        ) {
            self.type = type
            self.packages = packages
            self.setupCommands = setupCommands
            self.network = network
            self.desktop = desktop
            self.env = env
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.containerSize = containerSize
        }
    }
}

extension OpenAI.AgentEnvironmentParamOpenaiHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentEnvironmentParamOpenaiHosted.ContainerSize {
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

extension OpenAI.AgentEnvironmentParamOpenaiHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiHosted = "openai_hosted"
    }
}

extension OpenAI.AgentEnvironmentParamOpenaiHosted {
    public enum ContainerSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}
