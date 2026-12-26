public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import IETF_RFC_3986
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputFileContentForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.InputFileContentForm.TypeValue
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: OpenAI.InputFileContentForm.Detail?

        public init(
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm? = nil,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            detail: OpenAI.InputFileContentForm.Detail? = nil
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
            type: OpenAI.InputFileContentForm.TypeValue,
            fileId: String?,
            filename: String?,
            fileData: String?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            detail: OpenAI.InputFileContentForm.Detail?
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

extension OpenAI.InputFileContentForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputFileContentForm.Detail {
    public var description: String { rawValue }
}

extension OpenAI.InputFileContentForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}

extension OpenAI.InputFileContentForm {
    public enum Detail: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case low
        case high
    }
}
