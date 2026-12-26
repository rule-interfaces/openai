public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFunctionToolChoiceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveFunctionToolChoiceParam.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .function
        }

        private init(type: OpenAI.LiveFunctionToolChoiceParam.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.LiveFunctionToolChoiceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveFunctionToolChoiceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
