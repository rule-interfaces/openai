public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileAnnotation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FileAnnotation.TypeValue
        public var source: OpenAI.FileAnnotationSource

        public init(source: OpenAI.FileAnnotationSource) {
            self.source = source
            self.type = .file
        }

        private init(type: OpenAI.FileAnnotation.TypeValue, source: OpenAI.FileAnnotationSource) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI.FileAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FileAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
