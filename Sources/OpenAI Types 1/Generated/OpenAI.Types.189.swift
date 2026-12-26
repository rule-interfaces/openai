public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileParamFileId: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedEnvironmentFileParamFileId.TypeValue
        public var fileId: String
        public var path: String

        public init(fileId: String, path: String) {
            self.fileId = fileId
            self.path = path
            self.type = .fileId
        }

        private init(type: OpenAI.HostedEnvironmentFileParamFileId.TypeValue, fileId: String, path: String) {
            self.type = type
            self.fileId = fileId
            self.path = path
        }
    }
}

extension OpenAI.HostedEnvironmentFileParamFileId.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedEnvironmentFileParamFileId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileId = "file_id"
    }
}
