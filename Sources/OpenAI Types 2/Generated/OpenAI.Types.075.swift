public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct RealtimeReasoningForm: Hashable, Sendable, Form.Coded {
        public var effort: OpenAI.RealtimeReasoningForm.Effort?

        public init(effort: OpenAI.RealtimeReasoningForm.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.RealtimeReasoningForm.Effort {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeReasoningForm {
    public enum Effort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
    }
}
