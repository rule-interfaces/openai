public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchDeleteFileOperationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchDeleteFileOperationParam.TypeValue
        public var path: String

        public init(path: String) {
            self.path = path
            self.type = .deleteFile
        }

        private init(type: OpenAI.BetaApplyPatchDeleteFileOperationParam.TypeValue, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension OpenAI.BetaApplyPatchDeleteFileOperationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchDeleteFileOperationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteFile = "delete_file"
    }
}
