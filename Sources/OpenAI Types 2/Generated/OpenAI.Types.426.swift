public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceToolRefParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.NamespaceToolRefParam.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .namespace
        }

        private init(type: OpenAI.NamespaceToolRefParam.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.NamespaceToolRefParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.NamespaceToolRefParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}
