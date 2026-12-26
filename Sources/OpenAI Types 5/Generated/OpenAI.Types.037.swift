public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.PublicEnvironmentResource.TypeValue
        public var id: String
        public let object: OpenAI.PublicEnvironmentResource.Object
        public var status: OpenAI.PublicEnvironmentResource.Status
        public var files: [OpenAI.HostedEnvironmentFileResource]
        public var skills: [OpenAI.HostedSkillResource]
        public var plugins: [OpenAI.HostedPluginResourceInline]

        public init(
            type: OpenAI.PublicEnvironmentResource.TypeValue,
            id: String,
            status: OpenAI.PublicEnvironmentResource.Status,
            files: [OpenAI.HostedEnvironmentFileResource],
            skills: [OpenAI.HostedSkillResource],
            plugins: [OpenAI.HostedPluginResourceInline]
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.files = files
            self.skills = skills
            self.plugins = plugins
            self.object = .agentEnvironment
        }

        private init(
            type: OpenAI.PublicEnvironmentResource.TypeValue,
            id: String,
            object: OpenAI.PublicEnvironmentResource.Object,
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

extension OpenAI.PublicEnvironmentResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai_hosted": .openaiHosted
            case "self_hosted": .selfHosted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openaiHosted: "openai_hosted"
        case .selfHosted: "self_hosted"
        case .other(let value): value
        }
    }
}

extension OpenAI.PublicEnvironmentResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PublicEnvironmentResource.Status {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.PublicEnvironmentResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openaiHosted
        case selfHosted
        case other(String)
    }
}

extension OpenAI.PublicEnvironmentResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentEnvironment = "agent.environment"
    }
}

extension OpenAI.PublicEnvironmentResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case connected
        case disconnected
        case suspended
        case expired
        case failed
        case other(String)
    }
}
