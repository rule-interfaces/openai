public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.VaultResource.Object
        public var metadata: [String: String]
        public var createdAt: Int64
        public var name: String?

        public init(id: String, metadata: [String: String], createdAt: Int64, name: String? = nil) {
            self.id = id
            self.metadata = metadata
            self.createdAt = createdAt
            self.name = name
            self.object = .vault
        }

        private init(id: String, object: OpenAI.VaultResource.Object, metadata: [String: String], createdAt: Int64, name: String?) {
            self.id = id
            self.object = object
            self.metadata = metadata
            self.createdAt = createdAt
            self.name = name
        }
    }
}

extension OpenAI.VaultResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.VaultResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vault
    }
}
