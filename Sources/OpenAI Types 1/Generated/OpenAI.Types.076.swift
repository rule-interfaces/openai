public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSkillVersionResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DeletedSkillVersionResource.Object
        public var deleted: Bool
        public var id: String
        public var version: String

        public init(deleted: Bool, id: String, version: String) {
            self.deleted = deleted
            self.id = id
            self.version = version
            self.object = .skillVersionDeleted
        }

        private init(object: OpenAI.DeletedSkillVersionResource.Object, deleted: Bool, id: String, version: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
            self.version = version
        }
    }
}

extension OpenAI.DeletedSkillVersionResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedSkillVersionResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillVersionDeleted = "skill.version.deleted"
    }
}
