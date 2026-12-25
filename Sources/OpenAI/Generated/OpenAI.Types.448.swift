public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedTemplateSkillResourceSkillReference: Hashable, Sendable, JSON.Coded {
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
    public struct HostedTemplateSkillResourceInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String

        public init(type: String, name: String, description: String) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedTemplateFileResourceFileId: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var path: String

        public init(type: String, fileId: String, path: String) {
            self.type = type
            self.fileId = fileId
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedTemplateFileResourceInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var sizeBytes: Int64

        public init(type: String, path: String, sizeBytes: Int64) {
            self.type = type
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileResourceFileId: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var fileId: String
        public var path: String
        public var sizeBytes: Int64

        public init(type: String, id: String, fileId: String, path: String, sizeBytes: Int64) {
            self.type = type
            self.id = id
            self.fileId = fileId
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileResourceInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var path: String
        public var sizeBytes: Int64

        public init(type: String, id: String, path: String, sizeBytes: Int64) {
            self.type = type
            self.id = id
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}
