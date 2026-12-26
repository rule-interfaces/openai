public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroupListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectGroupListResource.Object
        public var data: [OpenAI.ProjectGroup]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.ProjectGroup], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .list
        }

        private init(object: OpenAI.ProjectGroupListResource.Object, data: [OpenAI.ProjectGroup], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.ProjectGroupListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectGroupListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
