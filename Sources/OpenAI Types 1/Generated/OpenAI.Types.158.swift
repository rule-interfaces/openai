public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.Group.Object
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var scimManaged: Bool

        public init(id: String, name: String, createdAt: Int64, scimManaged: Bool) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.scimManaged = scimManaged
            self.object = .group
        }

        private init(object: OpenAI.Group.Object, id: String, name: String, createdAt: Int64, scimManaged: Bool) {
            self.object = object
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.scimManaged = scimManaged
        }
    }
}

extension OpenAI.Group.Object {
    public var description: String { rawValue }
}

extension OpenAI.Group {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
