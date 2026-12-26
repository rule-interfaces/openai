public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolRefParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionToolRefParam.TypeValue
        public var name: String
        public var namespace: String?

        public init(name: String, namespace: String? = nil) {
            self.name = name
            self.namespace = namespace
            self.type = .function
        }

        private init(type: OpenAI.FunctionToolRefParam.TypeValue, name: String, namespace: String?) {
            self.type = type
            self.name = name
            self.namespace = namespace
        }
    }
}

extension OpenAI.FunctionToolRefParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionToolRefParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
