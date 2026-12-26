public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchCreateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchCreateFileOperationParam.TypeValue
        public var path: String
        public var diff: String

        public init(path: String, diff: String) {
            self.path = path
            self.diff = diff
            self.type = .createFile
        }

        private init(type: OpenAI.BetaApplyPatchCreateFileOperationParam.TypeValue, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI.BetaApplyPatchCreateFileOperationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchCreateFileOperationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFile = "create_file"
    }
}
