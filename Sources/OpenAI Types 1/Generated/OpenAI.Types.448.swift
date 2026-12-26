public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolRefParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolRefParam.TypeValue
        public var name: String
        public var namespace: String?

        public init(name: String, namespace: String? = nil) {
            self.name = name
            self.namespace = namespace
            self.type = .custom
        }

        private init(type: OpenAI.BetaCustomToolRefParam.TypeValue, name: String, namespace: String?) {
            self.type = type
            self.name = name
            self.namespace = namespace
        }
    }
}

extension OpenAI.BetaCustomToolRefParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolRefParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
