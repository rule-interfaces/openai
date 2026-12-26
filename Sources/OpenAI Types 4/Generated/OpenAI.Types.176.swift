public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.OutputTextContent.TypeValue
        public var text: String
        public var annotations: [OpenAI.Annotation]
        public var logprobs: [OpenAI.LogProb]

        public init(text: String, annotations: [OpenAI.Annotation], logprobs: [OpenAI.LogProb]) {
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
            self.type = .outputText
        }

        private init(type: OpenAI.OutputTextContent.TypeValue, text: String, annotations: [OpenAI.Annotation], logprobs: [OpenAI.LogProb]) {
            self.type = type
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.OutputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.OutputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
