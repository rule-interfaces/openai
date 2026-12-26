public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificCodeInterpreterParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificCodeInterpreterParam.TypeValue

        public init() {
            self.type = .codeInterpreter
        }

        private init(type: OpenAI.LiveSpecificCodeInterpreterParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificCodeInterpreterParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificCodeInterpreterParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}
