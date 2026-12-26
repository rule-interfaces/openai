public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillVersionListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.SkillVersionListResource.Object
        public var data: [OpenAI.SkillVersionResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.SkillVersionResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAI.SkillVersionListResource.Object, data: [OpenAI.SkillVersionResource], hasMore: Bool, firstId: String?, lastId: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.SkillVersionListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SkillVersionListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
