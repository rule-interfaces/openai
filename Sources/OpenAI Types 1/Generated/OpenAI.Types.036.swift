public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderPython: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GraderPython.TypeValue
        public var name: String
        public var source: String
        public var imageTag: String?

        public init(name: String, source: String, imageTag: String? = nil) {
            self.name = name
            self.source = source
            self.imageTag = imageTag
            self.type = .python
        }

        private init(type: OpenAI.GraderPython.TypeValue, name: String, source: String, imageTag: String?) {
            self.type = type
            self.name = name
            self.source = source
            self.imageTag = imageTag
        }
    }
}

extension OpenAI.GraderPython.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GraderPython {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case python
    }
}
