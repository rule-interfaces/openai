public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var containerId: String
        public var createdAt: Int64
        public var bytes: Int64
        public var path: String
        public var source: String

        public init(id: String, object: String, containerId: String, createdAt: Int64, bytes: Int64, path: String, source: String) {
            self.id = id
            self.object = object
            self.containerId = containerId
            self.createdAt = createdAt
            self.bytes = bytes
            self.path = path
            self.source = source
        }
    }
}
