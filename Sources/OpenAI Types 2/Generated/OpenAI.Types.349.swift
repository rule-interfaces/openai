public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveNamespaceToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveNamespaceToolInputParam.TypeValue

        public init() {
            self.type = .namespace
        }

        private init(type: OpenAI.LiveNamespaceToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveNamespaceToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveNamespaceToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}
