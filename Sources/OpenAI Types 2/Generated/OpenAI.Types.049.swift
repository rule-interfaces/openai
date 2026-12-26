public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.Role.Object
        public var id: String
        public var name: String
        public var permissions: [String]
        public var resourceType: String
        public var predefinedRole: Bool
        public var description: String?

        public init(id: String, name: String, permissions: [String], resourceType: String, predefinedRole: Bool, description: String? = nil) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.resourceType = resourceType
            self.predefinedRole = predefinedRole
            self.description = description
            self.object = .role
        }

        private init(object: OpenAI.Role.Object, id: String, name: String, permissions: [String], resourceType: String, predefinedRole: Bool, description: String?) {
            self.object = object
            self.id = id
            self.name = name
            self.permissions = permissions
            self.resourceType = resourceType
            self.predefinedRole = predefinedRole
            self.description = description
        }
    }
}

extension OpenAI.Role.Object {
    public var description: String { rawValue }
}

extension OpenAI.Role {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}
