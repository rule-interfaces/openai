public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificFunctionShellParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificFunctionShellParam.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: OpenAI.LiveSpecificFunctionShellParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificFunctionShellParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificFunctionShellParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
