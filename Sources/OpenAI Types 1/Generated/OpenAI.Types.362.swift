public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String
        public let type: OpenAI.DecisionInputImage.TypeValue
        public var detail: OpenAI.DecisionInputImage.Detail?
        public var promptCacheBreakpoint: OpenAI.DecisionInputImage.PromptCacheBreakpoint?

        public init(imageUrl: String, detail: OpenAI.DecisionInputImage.Detail? = nil, promptCacheBreakpoint: OpenAI.DecisionInputImage.PromptCacheBreakpoint? = nil) {
            self.imageUrl = imageUrl
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(imageUrl: String, type: OpenAI.DecisionInputImage.TypeValue, detail: OpenAI.DecisionInputImage.Detail?, promptCacheBreakpoint: OpenAI.DecisionInputImage.PromptCacheBreakpoint?) {
            self.imageUrl = imageUrl
            self.type = type
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.DecisionInputImage.Detail {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .auto: "auto"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenAI.DecisionInputImage.PromptCacheBreakpoint.Mode {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputImage.PromptCacheBreakpoint {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}

extension OpenAI.DecisionInputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}

extension OpenAI.DecisionInputImage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpoint: Hashable, Sendable, JSON.Coded {
        public let mode: OpenAI.DecisionInputImage.PromptCacheBreakpoint.Mode

        public init() {
            self.mode = .explicit
        }

        private init(mode: OpenAI.DecisionInputImage.PromptCacheBreakpoint.Mode) {
            self.mode = mode
        }
    }
}

extension OpenAI.DecisionInputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}
