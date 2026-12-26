public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    public indirect enum VoiceIdsOrCustomVoiceForm: Hashable, Sendable, Form.Coded {
        case any(String)
        case object(OpenAI.VoiceIdsOrCustomVoiceForm.Object)
    }
}

extension OpenAI.VoiceIdsOrCustomVoiceForm {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(String.fields, node) { return .any(value) }
                if let value = OpenAI.read(OpenAI.VoiceIdsOrCustomVoiceForm.Object.fields, node) { return .object(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .any(let value): try String.fields.serialize(value, into: &node)
                case .object(let value): try OpenAI.VoiceIdsOrCustomVoiceForm.Object.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.VoiceIdsOrCustomVoiceForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
