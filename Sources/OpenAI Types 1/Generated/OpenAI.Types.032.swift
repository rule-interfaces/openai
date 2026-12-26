public import Form
public import Form_Macros

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct FileExpirationAfterForm: Hashable, Sendable, Form.Coded {
        public let anchor: OpenAI.FileExpirationAfterForm.Anchor
        public var seconds: Int64

        public init(seconds: Int64) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: OpenAI.FileExpirationAfterForm.Anchor, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAI.FileExpirationAfterForm.Anchor {
    public var description: String { rawValue }
}

extension OpenAI.FileExpirationAfterForm {
    public enum Anchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}
