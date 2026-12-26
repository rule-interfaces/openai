public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputFileContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputFileContent.TypeValue
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: OpenAI.BetaInputFileContent.Detail?

        public init(
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            detail: OpenAI.BetaInputFileContent.Detail? = nil
        ) {
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileUrl = fileUrl
            self.detail = detail
            self.type = .inputFile
        }

        private init(
            type: OpenAI.BetaInputFileContent.TypeValue,
            fileId: String?,
            filename: String?,
            fileData: String?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            detail: OpenAI.BetaInputFileContent.Detail?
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

extension OpenAI.BetaInputFileContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputFileContent.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaInputFileContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}

extension OpenAI.BetaInputFileContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
