public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct PromptCacheBreakpointConfigForm: Hashable, Sendable, Form.Coded {
        public let mode: OpenAI.PromptCacheBreakpointConfigForm.Mode
        public var ttl: OpenAI.PromptCacheBreakpointConfigForm.Ttl?

        public init(ttl: OpenAI.PromptCacheBreakpointConfigForm.Ttl? = nil) {
            self.ttl = ttl
            self.mode = .explicit
        }

        private init(mode: OpenAI.PromptCacheBreakpointConfigForm.Mode, ttl: OpenAI.PromptCacheBreakpointConfigForm.Ttl?) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheBreakpointConfigForm.Mode {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheBreakpointConfigForm.Ttl {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheBreakpointConfigForm {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case explicit
    }
}

extension OpenAI.PromptCacheBreakpointConfigForm {
    public enum Ttl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _30M = "30m"
        case _12H = "12h"
    }
}
