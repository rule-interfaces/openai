public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    public indirect enum RealtimeTruncationForm: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.RealtimeTruncationForm.Choice)
        case retentionRatioTruncation(OpenAI.RealtimeTruncationForm.RetentionRatioTruncation)
    }
}

extension OpenAI.RealtimeTruncationForm.Choice {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTruncationForm.RetentionRatioTruncation {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case retentionRatio = "retention_ratio"
    }
}

extension OpenAI.RealtimeTruncationForm.RetentionRatioTruncation {
    @Form(keys: .snake, arrays: .repeated)
    public struct TokenLimits: Hashable, Sendable, Form.Coded {
        public var postInstructions: Int64?

        public init(postInstructions: Int64? = nil) {
            self.postInstructions = postInstructions
        }
    }
}

extension OpenAI.RealtimeTruncationForm {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.RealtimeTruncationForm.Choice.fields, node) { return .choice(value) }
                if let value = OpenAI.read(OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.fields, node) { return .retentionRatioTruncation(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try OpenAI.RealtimeTruncationForm.Choice.fields.serialize(value, into: &node)
                case .retentionRatioTruncation(let value): try OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.RealtimeTruncationForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case disabled
    }
}

extension OpenAI.RealtimeTruncationForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetentionRatioTruncation: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TypeValue
        public var retentionRatio: Double
        public var tokenLimits: OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TokenLimits?

        public init(retentionRatio: Double, tokenLimits: OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TokenLimits? = nil) {
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
            self.type = .retentionRatio
        }

        private init(type: OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TypeValue, retentionRatio: Double, tokenLimits: OpenAI.RealtimeTruncationForm.RetentionRatioTruncation.TokenLimits?) {
            self.type = type
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
        }
    }
}
