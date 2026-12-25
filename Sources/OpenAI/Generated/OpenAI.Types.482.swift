public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLocalSkillParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var path: String

        public init(name: String, description: String, path: String) {
            self.name = name
            self.description = description
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var annotations: [OpenAI.BetaAnnotation]
        public var logprobs: [OpenAI.BetaLogProb]

        public init(type: String, text: String, annotations: [OpenAI.BetaAnnotation], logprobs: [OpenAI.BetaLogProb]) {
            self.type = type
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSummaryTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaRefusalContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var refusal: String

        public init(type: String, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}
