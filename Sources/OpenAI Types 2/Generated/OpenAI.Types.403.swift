public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsFunctionObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.TypeValue
        public var id: String?
        public var function: OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.Function?

        public init(index: Int64, id: String? = nil, function: OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.Function? = nil) {
            self.index = index
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(index: Int64, type: OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.TypeValue, id: String?, function: OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.Function?) {
            self.index = index
            self.type = type
            self.id = id
            self.function = function
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arguments: String?
        public var output: String?

        public init(name: String? = nil, arguments: String? = nil, output: String? = nil) {
            self.name = name
            self.arguments = arguments
            self.output = output
        }
    }
}
