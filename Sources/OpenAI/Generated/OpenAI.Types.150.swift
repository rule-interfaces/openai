public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEnvironmentParamOpenaiHosted: Hashable, Sendable, JSON.Coded {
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
        public var environmentTemplateId: String?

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
            environmentTemplateId: String? = nil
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
            self.environmentTemplateId = environmentTemplateId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.PublicEnvironmentResource.TypeValue
        public var id: String
        public var object: String
        public var status: OpenAI.PublicEnvironmentResource.Status
        public var files: [OpenAI.HostedEnvironmentFileResource]
        public var skills: [OpenAI.HostedSkillResource]
        public var plugins: [OpenAI.HostedPluginResourceInline]

        public init(
            type: OpenAI.PublicEnvironmentResource.TypeValue,
            id: String,
            object: String,
            status: OpenAI.PublicEnvironmentResource.Status,
            files: [OpenAI.HostedEnvironmentFileResource],
            skills: [OpenAI.HostedSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline]
        ) {
            self.type = type
            self.id = id
            self.object = object
            self.status = status
            self.files = files
            self.skills = skills
            self.plugins = plugins
        }
    }
}

extension OpenAI.PublicEnvironmentResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case openaiHosted
        case selfHosted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "openai_hosted": .openaiHosted
                case "self_hosted": .selfHosted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .openaiHosted: "openai_hosted"
            case .selfHosted: "self_hosted"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.PublicEnvironmentResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case ready
        case connected
        case disconnected
        case suspended
        case expired
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "ready": .ready
                case "connected": .connected
                case "disconnected": .disconnected
                case "suspended": .suspended
                case "expired": .expired
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .ready: "ready"
            case .connected: "connected"
            case .disconnected: "disconnected"
            case .suspended: "suspended"
            case .expired: "expired"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
