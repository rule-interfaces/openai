public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaNamespaceToolRefParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaNamespaceToolRefParam.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .namespace
        }

        private init(type: OpenAI.BetaNamespaceToolRefParam.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.BetaNamespaceToolRefParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaNamespaceToolRefParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}
