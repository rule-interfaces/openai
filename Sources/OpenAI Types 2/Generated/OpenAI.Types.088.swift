public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadPart: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var uploadId: String
        public let object: OpenAI.UploadPart.Object

        public init(id: String, createdAt: Int64, uploadId: String) {
            self.id = id
            self.createdAt = createdAt
            self.uploadId = uploadId
            self.object = .uploadPart
        }

        private init(id: String, createdAt: Int64, uploadId: String, object: OpenAI.UploadPart.Object) {
            self.id = id
            self.createdAt = createdAt
            self.uploadId = uploadId
            self.object = object
        }
    }
}

extension OpenAI.UploadPart.Object {
    public var description: String { rawValue }
}

extension OpenAI.UploadPart {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadPart = "upload.part"
    }
}
