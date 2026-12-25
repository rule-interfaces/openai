public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.DecisionInputText.PromptCacheBreakpoint?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.DecisionInputText.PromptCacheBreakpoint? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.DecisionInputText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpoint: Hashable, Sendable, JSON.Coded {
        public var mode: String

        public init(mode: String) {
            self.mode = mode
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String
        public var type: String
        public var detail: OpenAI.DecisionInputImage.Detail?
        public var promptCacheBreakpoint: OpenAI.DecisionInputImage.PromptCacheBreakpoint?

        public init(imageUrl: String, type: String, detail: OpenAI.DecisionInputImage.Detail? = nil, promptCacheBreakpoint: OpenAI.DecisionInputImage.PromptCacheBreakpoint? = nil) {
            self.imageUrl = imageUrl
            self.type = type
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.DecisionInputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case high
        case auto
        case original
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "high": .high
                case "auto": .auto
                case "original": .original
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .high: "high"
            case .auto: "auto"
            case .original: "original"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.DecisionInputImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpoint: Hashable, Sendable, JSON.Coded {
        public var mode: String

        public init(mode: String) {
            self.mode = mode
        }
    }
}
