public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ContainerListResource.Object
        public var data: [OpenAI.ContainerResource]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(data: [OpenAI.ContainerResource], firstId: String, lastId: String, hasMore: Bool) {
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
            self.object = .list
        }

        private init(object: OpenAI.ContainerListResource.Object, data: [OpenAI.ContainerResource], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI.ContainerListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ContainerListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
