public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchUpdateFileOperation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchUpdateFileOperation.TypeValue
        public var path: String
        public var diff: String

        public init(path: String, diff: String) {
            self.path = path
            self.diff = diff
            self.type = .updateFile
        }

        private init(type: OpenAI.ApplyPatchUpdateFileOperation.TypeValue, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI.ApplyPatchUpdateFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchUpdateFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateFile = "update_file"
    }
}
