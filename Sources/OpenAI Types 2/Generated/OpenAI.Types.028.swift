public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyDeleteResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectApiKeyDeleteResponse.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationProjectApiKeyDeleted
        }

        private init(object: OpenAI.ProjectApiKeyDeleteResponse.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.ProjectApiKeyDeleteResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectApiKeyDeleteResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectApiKeyDeleted = "organization.project.api_key.deleted"
    }
}
