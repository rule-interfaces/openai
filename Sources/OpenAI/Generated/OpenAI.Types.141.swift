public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersionListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SkillVersionResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SkillVersionResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersionResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var skillId: String
        public var version: String
        public var createdAt: Int64
        public var name: String
        public var description: String

        public init(object: String, id: String, skillId: String, version: String, createdAt: Int64, name: String, description: String) {
            self.object = object
            self.id = id
            self.skillId = skillId
            self.version = version
            self.createdAt = createdAt
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSkillVersionResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String
        public var version: String

        public init(object: String, deleted: Bool, id: String, version: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
            self.version = version
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SkillResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SkillResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var name: String
        public var description: String
        public var createdAt: Int64
        public var defaultVersion: String
        public var latestVersion: String

        public init(id: String, object: String, name: String, description: String, createdAt: Int64, defaultVersion: String, latestVersion: String) {
            self.id = id
            self.object = object
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.defaultVersion = defaultVersion
            self.latestVersion = latestVersion
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSkillResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String

        public init(object: String, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}
