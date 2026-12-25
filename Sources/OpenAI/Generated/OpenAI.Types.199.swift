public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputTextContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputImageContentParamAutoParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String?
        public var fileId: String?
        public var detail: OpenAI.BetaInputImageContentParamAutoParam.Detail?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            type: String,
            imageUrl: String? = nil,
            fileId: String? = nil,
            detail: OpenAI.BetaInputImageContentParamAutoParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputImageContentParamAutoParam {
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
    public struct BetaInputFileContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var fileUrl: String?
        public var detail: OpenAI.BetaInputFileContentParam.Detail?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            type: String,
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            fileUrl: String? = nil,
            detail: OpenAI.BetaInputFileContentParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
            self.type = type
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.fileUrl = fileUrl
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputFileContentParam {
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
