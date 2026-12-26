public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentResourceOpenaiHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentEnvironmentResourceOpenaiHosted.TypeValue
        public var packages: OpenAI.EnvironmentPackagesResource
        public var containerSize: OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize?
        public var network: OpenAI.NetworkPolicyResource?
        public var desktop: OpenAI.DesktopResource?
        public var skills: [OpenAI.AgentEnvironmentSkillResourceSkillReference]?
        public var setupCommands: [OpenAI.SetupCommandResource]?

        public init(
            packages: OpenAI.EnvironmentPackagesResource,
            containerSize: OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize? = nil,
            network: OpenAI.NetworkPolicyResource? = nil,
            desktop: OpenAI.DesktopResource? = nil,
            skills: [OpenAI.AgentEnvironmentSkillResourceSkillReference]? = nil,
            setupCommands: [OpenAI.SetupCommandResource]? = nil
        ) {
            self.packages = packages
            self.containerSize = containerSize
            self.network = network
            self.desktop = desktop
            self.skills = skills
            self.setupCommands = setupCommands
            self.type = .openaiHosted
        }

        private init(
            type: OpenAI.AgentEnvironmentResourceOpenaiHosted.TypeValue,
            packages: OpenAI.EnvironmentPackagesResource,
            containerSize: OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize?,
            network: OpenAI.NetworkPolicyResource?,
            desktop: OpenAI.DesktopResource?,
            skills: [OpenAI.AgentEnvironmentSkillResourceSkillReference]?,
            setupCommands: [OpenAI.SetupCommandResource]?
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

extension OpenAI.AgentEnvironmentResourceOpenaiHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentEnvironmentResourceOpenaiHosted.ContainerSize {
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

extension OpenAI.AgentEnvironmentResourceOpenaiHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiHosted = "openai_hosted"
    }
}

extension OpenAI.AgentEnvironmentResourceOpenaiHosted {
    public enum ContainerSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}
