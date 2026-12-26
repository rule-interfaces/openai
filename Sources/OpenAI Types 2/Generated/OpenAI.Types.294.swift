public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFunctionObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue
        public var function: OpenAI.RunStepDetailsToolCallsFunctionObject.Function

        public init(id: String, function: OpenAI.RunStepDetailsToolCallsFunctionObject.Function) {
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(id: String, type: OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue, function: OpenAI.RunStepDetailsToolCallsFunctionObject.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsFunctionObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenAI.RunStepDetailsToolCallsFunctionObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String
        public var output: String?

        public init(name: String, arguments: String, output: String? = nil) {
            self.name = name
            self.arguments = arguments
            self.output = output
        }
    }
}
