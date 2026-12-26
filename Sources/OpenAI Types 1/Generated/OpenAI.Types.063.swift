public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ExternalStorageDeletedResource.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationExternalStorageDeleted
        }

        private init(object: OpenAI.ExternalStorageDeletedResource.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.ExternalStorageDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ExternalStorageDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationExternalStorageDeleted = "organization.external_storage.deleted"
    }
}
