public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileResourceFileId: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedEnvironmentFileResourceFileId.TypeValue
        public var id: String
        public var fileId: String
        public var path: String
        public var sizeBytes: Int64

        public init(id: String, fileId: String, path: String, sizeBytes: Int64) {
            self.id = id
            self.fileId = fileId
            self.path = path
            self.sizeBytes = sizeBytes
            self.type = .fileId
        }

        private init(type: OpenAI.HostedEnvironmentFileResourceFileId.TypeValue, id: String, fileId: String, path: String, sizeBytes: Int64) {
            self.type = type
            self.id = id
            self.fileId = fileId
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI.HostedEnvironmentFileResourceFileId.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedEnvironmentFileResourceFileId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileId = "file_id"
    }
}
