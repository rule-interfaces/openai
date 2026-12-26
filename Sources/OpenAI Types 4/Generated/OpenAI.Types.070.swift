public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentTemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.EnvironmentTemplateResource.Object
        public var createdAt: Int64
        public var updatedAt: Int64
        public var packages: OpenAI.EnvironmentPackagesResource
        public var network: OpenAI.NetworkPolicyResource
        public var desktop: OpenAI.DesktopResource
        public var capabilityDirectories: [String]
        public var skills: [OpenAI.HostedTemplateSkillResource]
        public var plugins: [OpenAI.HostedPluginResourceInline]
        public var files: [OpenAI.HostedTemplateFileResource]
        public var name: String?

        public init(
            id: String,
            createdAt: Int64,
            updatedAt: Int64,
            packages: OpenAI.EnvironmentPackagesResource,
            network: OpenAI.NetworkPolicyResource,
            desktop: OpenAI.DesktopResource,
            capabilityDirectories: [String],
            skills: [OpenAI.HostedTemplateSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline],
            files: [OpenAI.HostedTemplateFileResource],
            name: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.packages = packages
            self.network = network
            self.desktop = desktop
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.name = name
            self.object = .agentEnvironmentTemplate
        }

        private init(
            id: String,
            object: OpenAI.EnvironmentTemplateResource.Object,
            createdAt: Int64,
            updatedAt: Int64,
            packages: OpenAI.EnvironmentPackagesResource,
            network: OpenAI.NetworkPolicyResource,
            desktop: OpenAI.DesktopResource,
            capabilityDirectories: [String],
            skills: [OpenAI.HostedTemplateSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline],
            files: [OpenAI.HostedTemplateFileResource],
            name: String?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.packages = packages
            self.network = network
            self.desktop = desktop
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.name = name
        }
    }
}

extension OpenAI.EnvironmentTemplateResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentTemplateResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentEnvironmentTemplate = "agent.environment.template"
    }
}
