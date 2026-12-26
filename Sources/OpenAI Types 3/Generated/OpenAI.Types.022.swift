public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionTool.TypeValue
        public var function: OpenAI.FunctionObject

        public init(function: OpenAI.FunctionObject) {
            self.function = function
            self.type = .function
        }

        private init(type: OpenAI.ChatCompletionTool.TypeValue, function: OpenAI.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
