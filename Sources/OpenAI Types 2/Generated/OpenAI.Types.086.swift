public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageRequestContentTextObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageRequestContentTextObject.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.MessageRequestContentTextObject.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageRequestContentTextObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageRequestContentTextObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
