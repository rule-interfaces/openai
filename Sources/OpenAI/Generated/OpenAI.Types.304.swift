public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileParamInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: String
        public var path: String

        public init(type: String, data: String, path: String) {
            self.type = type
            self.data = data
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillParamSkillReference: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skillId: String
        public var version: String?

        public init(type: String, skillId: String, version: String? = nil) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillParamInline: Hashable, Sendable, JSON.Coded {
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
    public struct InlineCapabilitySourceParamBase64: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mediaType: String
        public var data: String

        public init(type: String, mediaType: String, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentPackagesResource: Hashable, Sendable, JSON.Coded {
        public var python: [String]
        public var system: [String]
        public var npm: [String]

        public init(python: [String], system: [String], npm: [String]) {
            self.python = python
            self.system = system
            self.npm = npm
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicyResource: Hashable, Sendable, JSON.Coded {
        public var access: OpenAI.NetworkPolicyResource.Access
        public var allowedDomains: [String]

        public init(access: OpenAI.NetworkPolicyResource.Access, allowedDomains: [String]) {
            self.access = access
            self.allowedDomains = allowedDomains
        }
    }
}

extension OpenAI.NetworkPolicyResource {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case restricted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                case "restricted": .restricted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .restricted: "restricted"
            case .other(let value): value
            }
        }
    }
}
