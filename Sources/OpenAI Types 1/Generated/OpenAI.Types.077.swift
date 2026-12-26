public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSkillResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DeletedSkillResource.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .skillDeleted
        }

        private init(object: OpenAI.DeletedSkillResource.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI.DeletedSkillResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedSkillResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillDeleted = "skill.deleted"
    }
}
