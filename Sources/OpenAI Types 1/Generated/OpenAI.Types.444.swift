public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileAnnotationSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FileAnnotationSource.TypeValue
        public var filename: String

        public init(filename: String) {
            self.filename = filename
            self.type = .file
        }

        private init(type: OpenAI.FileAnnotationSource.TypeValue, filename: String) {
            self.type = type
            self.filename = filename
        }
    }
}

extension OpenAI.FileAnnotationSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FileAnnotationSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
