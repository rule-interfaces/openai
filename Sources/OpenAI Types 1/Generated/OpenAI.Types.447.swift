public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionToolRefParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionToolRefParam.TypeValue
        public var name: String
        public var namespace: String?

        public init(name: String, namespace: String? = nil) {
            self.name = name
            self.namespace = namespace
            self.type = .function
        }

        private init(type: OpenAI.BetaFunctionToolRefParam.TypeValue, name: String, namespace: String?) {
            self.type = type
            self.name = name
            self.namespace = namespace
        }
    }
}

extension OpenAI.BetaFunctionToolRefParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionToolRefParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
