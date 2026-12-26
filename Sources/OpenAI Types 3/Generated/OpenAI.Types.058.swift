public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import IETF_RFC_3986
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputImageContentForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.InputImageContentForm.TypeValue
        public var detail: OpenAI.InputImageContentForm.Detail
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?

        public init(
            detail: OpenAI.InputImageContentForm.Detail,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm? = nil
        ) {
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(
            type: OpenAI.InputImageContentForm.TypeValue,
            detail: OpenAI.InputImageContentForm.Detail,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?
        ) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputImageContentForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputImageContentForm.Detail {
    public var description: String { rawValue }
}

extension OpenAI.InputImageContentForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenAI.InputImageContentForm {
    public enum Detail: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case high
        case auto
        case original
    }
}
