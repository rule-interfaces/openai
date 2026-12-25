public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var containerId: String
        public var createdAt: Int64
        public var bytes: Int64
        public var path: String
        public var source: String

        public init(id: String, object: String, containerId: String, createdAt: Int64, bytes: Int64, path: String, source: String) {
            self.id = id
            self.object = object
            self.containerId = containerId
            self.createdAt = createdAt
            self.bytes = bytes
            self.path = path
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ContainerResource]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.ContainerResource], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillReferenceParam: Hashable, Sendable, JSON.Coded {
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
    public struct InlineSkillParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var source: OpenAI.InlineSkillSourceParam

        public init(type: String, name: String, description: String, source: OpenAI.InlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedDomains: [String]
        public var domainSecrets: [OpenAI.ContainerNetworkPolicyDomainSecretParam]?

        public init(type: String, allowedDomains: [String], domainSecrets: [OpenAI.ContainerNetworkPolicyDomainSecretParam]? = nil) {
            self.type = type
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
        }
    }
}
