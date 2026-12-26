public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersionResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.SkillVersionResource.Object
        public var id: String
        public var skillId: String
        public var version: String
        public var createdAt: Int64
        public var name: String
        public var description: String

        public init(id: String, skillId: String, version: String, createdAt: Int64, name: String, description: String) {
            self.id = id
            self.skillId = skillId
            self.version = version
            self.createdAt = createdAt
            self.name = name
            self.description = description
            self.object = .skillVersion
        }

        private init(object: OpenAI.SkillVersionResource.Object, id: String, skillId: String, version: String, createdAt: Int64, name: String, description: String) {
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

extension OpenAI.SkillVersionResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SkillVersionResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillVersion = "skill.version"
    }
}
