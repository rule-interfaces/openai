public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerScreenshotContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var detail: OpenAI.BetaComputerScreenshotContent.Detail
        public var imageUrl: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(
            type: String,
            detail: OpenAI.BetaComputerScreenshotContent.Detail,
            imageUrl: String? = nil,
            fileId: String? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil
        ) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaComputerScreenshotContent {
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
    public struct BetaEncryptedContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var encryptedContent: String

        public init(type: String, encryptedContent: String) {
            self.type = type
            self.encryptedContent = encryptedContent
        }
    }
}

extension OpenAI {
    public enum BetaToolCallCaller: Hashable, Sendable, JSON.Coded {
        indirect case betaDirectToolCallCaller(OpenAI.BetaDirectToolCallCaller)
        indirect case betaProgramToolCallCaller(OpenAI.BetaProgramToolCallCaller)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .betaProgramToolCallCaller(try OpenAI.BetaProgramToolCallCaller.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("direct") { return .betaDirectToolCallCaller(try OpenAI.BetaDirectToolCallCaller.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaDirectToolCallCaller(let value): try OpenAI.BetaDirectToolCallCaller.coder.json(value)
                    case .betaProgramToolCallCaller(let value): try OpenAI.BetaProgramToolCallCaller.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
