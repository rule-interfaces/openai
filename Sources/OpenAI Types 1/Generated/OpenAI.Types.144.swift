public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileContentSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalJsonlFileContentSource.TypeValue
        public var content: [OpenAI.EvalJsonlFileContentSource.Content]

        public init(content: [OpenAI.EvalJsonlFileContentSource.Content]) {
            self.content = content
            self.type = .fileContent
        }

        private init(type: OpenAI.EvalJsonlFileContentSource.TypeValue, content: [OpenAI.EvalJsonlFileContentSource.Content]) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.EvalJsonlFileContentSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalJsonlFileContentSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileContent = "file_content"
    }
}

extension OpenAI.EvalJsonlFileContentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var sample: JSON?

        public init(item: JSON, sample: JSON? = nil) {
            self.item = item
            self.sample = sample
        }
    }
}
