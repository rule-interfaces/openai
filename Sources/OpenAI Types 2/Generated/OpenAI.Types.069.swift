public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypedOrganizationResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.TypedOrganizationResource.Object
        public var id: String
        public var createdAt: Int64
        public var personal: Bool
        public var title: String?
        public var name: String?
        public var description: String?

        public init(id: String, createdAt: Int64, personal: Bool, title: String? = nil, name: String? = nil, description: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.personal = personal
            self.title = title
            self.name = name
            self.description = description
            self.object = .organization
        }

        private init(object: OpenAI.TypedOrganizationResource.Object, id: String, createdAt: Int64, personal: Bool, title: String?, name: String?, description: String?) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.personal = personal
            self.title = title
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI.TypedOrganizationResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.TypedOrganizationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}
