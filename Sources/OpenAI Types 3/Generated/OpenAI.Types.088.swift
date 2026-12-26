public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputFileContentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputFileContentParam.TypeValue
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: OpenAI.BetaInputFileContentParam.Detail?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            detail: OpenAI.BetaInputFileContentParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.fileUrl = fileUrl
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputFile
        }

        private init(
            type: OpenAI.BetaInputFileContentParam.TypeValue,
            fileId: String?,
            filename: String?,
            fileData: String?,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            detail: OpenAI.BetaInputFileContentParam.Detail?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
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

extension OpenAI.BetaInputFileContentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputFileContentParam.Detail {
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

extension OpenAI.BetaInputFileContentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}

extension OpenAI.BetaInputFileContentParam {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
