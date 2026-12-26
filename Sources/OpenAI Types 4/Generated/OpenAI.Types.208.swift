public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaOutputTextContent.TypeValue
        public var text: String
        public var annotations: [OpenAI.BetaAnnotation]
        public var logprobs: [OpenAI.BetaLogProb]

        public init(text: String, annotations: [OpenAI.BetaAnnotation], logprobs: [OpenAI.BetaLogProb]) {
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
            self.type = .outputText
        }

        private init(type: OpenAI.BetaOutputTextContent.TypeValue, text: String, annotations: [OpenAI.BetaAnnotation], logprobs: [OpenAI.BetaLogProb]) {
            self.type = type
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.BetaOutputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaOutputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
