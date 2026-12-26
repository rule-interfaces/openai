public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefusalContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RefusalContent.TypeValue
        public var refusal: String

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(type: OpenAI.RefusalContent.TypeValue, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI.RefusalContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RefusalContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
