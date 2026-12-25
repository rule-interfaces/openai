public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputImageContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var detail: OpenAI.BetaInputImageContent.Detail
        public var imageUrl: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(type: String, detail: OpenAI.BetaInputImageContent.Detail, imageUrl: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputImageContent {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputFileContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?
        public var fileUrl: String?
        public var detail: OpenAI.BetaInputFileContent.Detail?

        public init(
            type: String,
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil,
            fileUrl: String? = nil,
            detail: OpenAI.BetaInputFileContent.Detail? = nil
        ) {
            self.type = type
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileUrl = fileUrl
            self.detail = detail
        }
    }
}

extension OpenAI.BetaInputFileContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case low
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "low": .low
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .low: "low"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}
