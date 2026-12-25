public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedPluginParamInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var source: OpenAI.InlineCapabilitySourceParamBase64

        public init(type: String, name: String, description: String, source: OpenAI.InlineCapabilitySourceParamBase64) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentTemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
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
            object: String,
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedEnvironmentTemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.PublicEnvironmentResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.PublicEnvironmentResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
