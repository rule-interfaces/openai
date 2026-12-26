public import Form
public import Form_Macros

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct AudioTranscriptionForm: Hashable, Sendable, Form.Coded {
        public var model: String?
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var delay: OpenAI.AudioTranscriptionForm.Delay?

        public init(model: String? = nil, language: String? = nil, languages: [String]? = nil, keywords: [String]? = nil, prompt: String? = nil, delay: OpenAI.AudioTranscriptionForm.Delay? = nil) {
            self.model = model
            self.language = language
            self.languages = languages
            self.keywords = keywords
            self.prompt = prompt
            self.delay = delay
        }
    }
}

extension OpenAI.AudioTranscriptionForm.Delay {
    public var description: String { rawValue }
}

extension OpenAI.AudioTranscriptionForm {
    public enum Delay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
    }
}
