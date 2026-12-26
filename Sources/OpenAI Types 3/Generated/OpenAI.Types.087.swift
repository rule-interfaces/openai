public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputImageContentParamAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputImageContentParamAutoParam.TypeValue
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var detail: OpenAI.BetaInputImageContentParamAutoParam.Detail?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            detail: OpenAI.BetaInputImageContentParamAutoParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(
            type: OpenAI.BetaInputImageContentParamAutoParam.TypeValue,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            detail: OpenAI.BetaInputImageContentParamAutoParam.Detail?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputImageContentParamAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputImageContentParamAutoParam.Detail {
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

extension OpenAI.BetaInputImageContentParamAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenAI.BetaInputImageContentParamAutoParam {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}
