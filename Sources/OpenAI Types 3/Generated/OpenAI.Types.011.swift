public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputFileContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputFileContent.TypeValue
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: OpenAI.InputFileContent.Detail?

        public init(
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            detail: OpenAI.InputFileContent.Detail? = nil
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
            type: OpenAI.InputFileContent.TypeValue,
            fileId: String?,
            filename: String?,
            fileData: String?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            detail: OpenAI.InputFileContent.Detail?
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

extension OpenAI.InputFileContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputFileContent.Detail {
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

extension OpenAI.InputFileContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}

extension OpenAI.InputFileContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
