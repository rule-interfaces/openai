public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionOutputTextParamOutputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionOutputTextParamOutputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .outputText
        }

        private init(type: OpenAI.SessionOutputTextParamOutputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.SessionOutputTextParamOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionOutputTextParamOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
