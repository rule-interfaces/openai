public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlAnnotation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.UrlAnnotation.TypeValue
        public var source: OpenAI.UrlAnnotationSource

        public init(source: OpenAI.UrlAnnotationSource) {
            self.source = source
            self.type = .url
        }

        private init(type: OpenAI.UrlAnnotation.TypeValue, source: OpenAI.UrlAnnotationSource) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI.UrlAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.UrlAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
