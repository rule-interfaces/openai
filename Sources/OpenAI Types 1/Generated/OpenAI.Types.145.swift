public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileIdSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalJsonlFileIdSource.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .fileId
        }

        private init(type: OpenAI.EvalJsonlFileIdSource.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension OpenAI.EvalJsonlFileIdSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalJsonlFileIdSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileId = "file_id"
    }
}
