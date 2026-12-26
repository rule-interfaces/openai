public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroupDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectGroupDeletedResource.Object
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
            self.object = .projectGroupDeleted
        }

        private init(object: OpenAI.ProjectGroupDeletedResource.Object, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectGroupDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectGroupDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGroupDeleted = "project.group.deleted"
    }
}
