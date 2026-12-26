public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchDeleteFileOperationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchDeleteFileOperationParam.TypeValue
        public var path: String

        public init(path: String) {
            self.path = path
            self.type = .deleteFile
        }

        private init(type: OpenAI.ApplyPatchDeleteFileOperationParam.TypeValue, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension OpenAI.ApplyPatchDeleteFileOperationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchDeleteFileOperationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteFile = "delete_file"
    }
}
