public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCodeInterpreterToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveCodeInterpreterToolInputParam.TypeValue

        public init() {
            self.type = .codeInterpreter
        }

        private init(type: OpenAI.LiveCodeInterpreterToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveCodeInterpreterToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveCodeInterpreterToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}
