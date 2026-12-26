public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedTemplateFileResourceInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedTemplateFileResourceInline.TypeValue
        public var path: String
        public var sizeBytes: Int64

        public init(path: String, sizeBytes: Int64) {
            self.path = path
            self.sizeBytes = sizeBytes
            self.type = .inline
        }

        private init(type: OpenAI.HostedTemplateFileResourceInline.TypeValue, path: String, sizeBytes: Int64) {
            self.type = type
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI.HostedTemplateFileResourceInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedTemplateFileResourceInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
