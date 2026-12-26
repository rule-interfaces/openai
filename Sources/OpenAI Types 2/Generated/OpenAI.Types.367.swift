import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialTextContentPartParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.LiveInitialTextContentPartParam.TypeValue.text)
        public let type: OpenAI.LiveInitialTextContentPartParam.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.LiveInitialTextContentPartParam.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.LiveInitialTextContentPartParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialTextContentPartParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
