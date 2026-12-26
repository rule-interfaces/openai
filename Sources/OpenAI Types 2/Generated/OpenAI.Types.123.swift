public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificFunctionShellParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpecificFunctionShellParam.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: OpenAI.SpecificFunctionShellParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SpecificFunctionShellParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpecificFunctionShellParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
