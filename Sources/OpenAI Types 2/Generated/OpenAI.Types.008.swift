public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct VadConfigForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.VadConfigForm.TypeValue
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var threshold: Double?

        public init(prefixPaddingMs: Int64? = nil, silenceDurationMs: Int64? = nil, threshold: Double? = nil) {
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.threshold = threshold
            self.type = .serverVad
        }

        private init(type: OpenAI.VadConfigForm.TypeValue, prefixPaddingMs: Int64?, silenceDurationMs: Int64?, threshold: Double?) {
            self.type = type
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.threshold = threshold
        }
    }
}

extension OpenAI.VadConfigForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VadConfigForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serverVad = "server_vad"
    }
}
