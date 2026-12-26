public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceOther: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionResourceOther.TypeValue

        public init() {
            self.type = .other
        }

        private init(type: OpenAI.WebSearchActionResourceOther.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.WebSearchActionResourceOther.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionResourceOther {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case other
    }
}
