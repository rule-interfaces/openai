public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerScreenshotContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerScreenshotContent.TypeValue
        public var detail: OpenAI.ComputerScreenshotContent.Detail
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(
            detail: OpenAI.ComputerScreenshotContent.Detail,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil
        ) {
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .computerScreenshot
        }

        private init(
            type: OpenAI.ComputerScreenshotContent.TypeValue,
            detail: OpenAI.ComputerScreenshotContent.Detail,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?
        ) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ComputerScreenshotContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerScreenshotContent.Detail {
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

extension OpenAI.ComputerScreenshotContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerScreenshot = "computer_screenshot"
    }
}

extension OpenAI.ComputerScreenshotContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}
