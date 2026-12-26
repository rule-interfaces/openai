public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentRefusalObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentRefusalObject.TypeValue
        public var refusal: String?

        public init(index: Int64, refusal: String? = nil) {
            self.index = index
            self.refusal = refusal
            self.type = .refusal
        }

        private init(index: Int64, type: OpenAI.MessageDeltaContentRefusalObject.TypeValue, refusal: String?) {
            self.index = index
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI.MessageDeltaContentRefusalObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentRefusalObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
