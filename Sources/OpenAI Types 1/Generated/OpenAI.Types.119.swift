public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSpecificFunctionShellParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaSpecificFunctionShellParam.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: OpenAI.BetaSpecificFunctionShellParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaSpecificFunctionShellParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaSpecificFunctionShellParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
