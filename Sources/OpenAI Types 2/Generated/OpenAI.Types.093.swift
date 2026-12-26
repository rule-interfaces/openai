public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCharacterResource: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var id: String?
        public var name: String?

        public init(createdAt: Int64, id: String? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReferenceInputParam: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
