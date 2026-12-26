public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagementParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var compactThreshold: Int64?

        public init(type: String, compactThreshold: Int64? = nil) {
            self.type = type
            self.compactThreshold = compactThreshold
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsCode: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AssistantToolsCode.TypeValue

        public init() {
            self.type = .codeInterpreter
        }

        private init(type: OpenAI.AssistantToolsCode.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AssistantToolsCode.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AssistantToolsCode {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}
