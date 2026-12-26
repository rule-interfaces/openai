public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SkillResource.Object
        public var name: String
        public var description: String
        public var createdAt: Int64
        public var defaultVersion: String
        public var latestVersion: String

        public init(id: String, name: String, description: String, createdAt: Int64, defaultVersion: String, latestVersion: String) {
            self.id = id
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.defaultVersion = defaultVersion
            self.latestVersion = latestVersion
            self.object = .skill
        }

        private init(id: String, object: OpenAI.SkillResource.Object, name: String, description: String, createdAt: Int64, defaultVersion: String, latestVersion: String) {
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

extension OpenAI.SkillResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SkillResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skill
    }
}
