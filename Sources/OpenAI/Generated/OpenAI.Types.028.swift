public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImageContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var detail: OpenAI.InputImageContent.Detail
        public var imageUrl: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(type: String, detail: OpenAI.InputImageContent.Detail, imageUrl: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputImageContent {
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
    public struct InputFileContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?
        public var fileUrl: String?
        public var detail: OpenAI.InputFileContent.Detail?

        public init(
            type: String,
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil,
            fileUrl: String? = nil,
            detail: OpenAI.InputFileContent.Detail? = nil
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

extension OpenAI.InputFileContent {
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
