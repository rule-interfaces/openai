public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextContent: Hashable, Sendable, JSON.Coded {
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
    public struct RefusalContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var refusal: String

        public init(type: String, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerScreenshotContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var detail: OpenAI.ComputerScreenshotContent.Detail
        public var imageUrl: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(type: String, detail: OpenAI.ComputerScreenshotContent.Detail, imageUrl: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ComputerScreenshotContent {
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
    public enum ConfigurationToolUpdate: Hashable, Sendable, JSON.Coded {
        indirect case replaceToolUpdateParam(OpenAI.ReplaceToolUpdateParam)
        indirect case incrementalToolUpdateParam(OpenAI.IncrementalToolUpdateParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["replace"]) { return .replaceToolUpdateParam(try OpenAI.ReplaceToolUpdateParam.coder.parse(json: json)) }
                    if json.isObject { return .incrementalToolUpdateParam(try OpenAI.IncrementalToolUpdateParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .replaceToolUpdateParam(let value): try OpenAI.ReplaceToolUpdateParam.coder.json(value)
                    case .incrementalToolUpdateParam(let value): try OpenAI.IncrementalToolUpdateParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
