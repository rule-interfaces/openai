public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImageContentParamAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputImageContentParamAutoParam.TypeValue
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var detail: OpenAI.InputImageContentParamAutoParam.Detail?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            detail: OpenAI.InputImageContentParamAutoParam.Detail? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil
        ) {
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(
            type: OpenAI.InputImageContentParamAutoParam.TypeValue,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            detail: OpenAI.InputImageContentParamAutoParam.Detail?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.detail = detail
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputImageContentParamAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputImageContentParamAutoParam.Detail {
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

extension OpenAI.InputImageContentParamAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenAI.InputImageContentParamAutoParam {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}
