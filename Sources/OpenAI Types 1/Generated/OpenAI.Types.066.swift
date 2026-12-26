public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantsNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.AssistantsNamedToolChoice.TypeValue
        public var function: OpenAI.AssistantsNamedToolChoice.Function?

        public init(type: OpenAI.AssistantsNamedToolChoice.TypeValue, function: OpenAI.AssistantsNamedToolChoice.Function? = nil) {
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.AssistantsNamedToolChoice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "function": .function
            case "code_interpreter": .codeInterpreter
            case "file_search": .fileSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .function: "function"
        case .codeInterpreter: "code_interpreter"
        case .fileSearch: "file_search"
        case .other(let value): value
        }
    }
}

extension OpenAI.AssistantsNamedToolChoice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case function
        case codeInterpreter
        case fileSearch
        case other(String)
    }
}

extension OpenAI.AssistantsNamedToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
