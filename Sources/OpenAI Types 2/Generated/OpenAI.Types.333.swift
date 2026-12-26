public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TypeParam.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .type
        }

        private init(type: OpenAI.TypeParam.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.TypeParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TypeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case type
    }
}
