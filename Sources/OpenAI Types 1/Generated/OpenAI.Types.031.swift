public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderPython: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalGraderPython.TypeValue
        public var name: String
        public var source: String
        public var imageTag: String?
        public var passThreshold: Double?

        public init(name: String, source: String, imageTag: String? = nil, passThreshold: Double? = nil) {
            self.name = name
            self.source = source
            self.imageTag = imageTag
            self.passThreshold = passThreshold
            self.type = .python
        }

        private init(type: OpenAI.EvalGraderPython.TypeValue, name: String, source: String, imageTag: String?, passThreshold: Double?) {
            self.type = type
            self.name = name
            self.source = source
            self.imageTag = imageTag
            self.passThreshold = passThreshold
        }
    }
}

extension OpenAI.EvalGraderPython.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalGraderPython {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case python
    }
}
