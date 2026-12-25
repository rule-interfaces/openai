public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImageContentParamAutoParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String?
        public var fileId: String?
        public var detail: OpenAI.InputImageContentParamAutoParam.Detail?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(
            type: String,
            imageUrl: String? = nil,
            fileId: String? = nil,
            detail: OpenAI.InputImageContentParamAutoParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputImageContentParamAutoParam {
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
    public struct InputFileContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var fileUrl: String?
        public var detail: OpenAI.InputFileContentParam.Detail?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(
            type: String,
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            fileUrl: String? = nil,
            detail: OpenAI.InputFileContentParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil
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

extension OpenAI.InputFileContentParam {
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
