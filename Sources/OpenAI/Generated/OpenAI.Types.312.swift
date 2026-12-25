public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentParamOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var packages: OpenAI.EnvironmentPackagesParam?
        public var setupCommands: [OpenAI.SetupCommandParam]?
        public var network: OpenAI.NetworkPolicyParam?
        public var desktop: OpenAI.DesktopParam?
        public var env: [String: String]?
        public var capabilityDirectories: [String]?
        public var skills: [OpenAI.HostedSkillParam]?
        public var plugins: [OpenAI.HostedPluginParamInline]?
        public var files: [OpenAI.HostedEnvironmentFileParam]?
        public var environmentId: String?
        public var environmentTemplateId: String?
        public var containerSize: OpenAI.EnvironmentParamOpenaiHosted.ContainerSize?

        public init(
            type: String,
            packages: OpenAI.EnvironmentPackagesParam? = nil,
            setupCommands: [OpenAI.SetupCommandParam]? = nil,
            network: OpenAI.NetworkPolicyParam? = nil,
            desktop: OpenAI.DesktopParam? = nil,
            env: [String: String]? = nil,
            capabilityDirectories: [String]? = nil,
            skills: [OpenAI.HostedSkillParam]? = nil,
            plugins: [OpenAI.HostedPluginParamInline]? = nil,
            files: [OpenAI.HostedEnvironmentFileParam]? = nil,
            environmentId: String? = nil,
            environmentTemplateId: String? = nil,
            containerSize: OpenAI.EnvironmentParamOpenaiHosted.ContainerSize? = nil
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
            self.environmentId = environmentId
            self.environmentTemplateId = environmentTemplateId
            self.containerSize = containerSize
        }
    }
}

extension OpenAI.EnvironmentParamOpenaiHosted {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentParamSelfHosted: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]?

        public init(type: String, workspaceDirectory: String, capabilityDirectories: [String]? = nil) {
            self.type = type
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
        }
    }
}
