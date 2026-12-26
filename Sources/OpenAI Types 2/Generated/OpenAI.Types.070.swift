public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    public indirect enum RealtimeAudioFormatsForm: Hashable, Sendable, Form.Coded {
        case object(OpenAI.RealtimeAudioFormatsForm.Object)
        case objectValue(OpenAI.RealtimeAudioFormatsForm.ObjectValue)
        case objectValueValue(OpenAI.RealtimeAudioFormatsForm.ObjectValueValue)
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.Object.fields, node) { return .object(value) }
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.ObjectValue.fields, node) { return .objectValue(value) }
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.ObjectValueValue.fields, node) { return .objectValueValue(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try OpenAI.RealtimeAudioFormatsForm.Object.fields.serialize(value, into: &node)
                case .objectValue(let value): try OpenAI.RealtimeAudioFormatsForm.ObjectValue.fields.serialize(value, into: &node)
                case .objectValueValue(let value): try OpenAI.RealtimeAudioFormatsForm.ObjectValueValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var rate: Int64?

        public init(type: String? = nil, rate: Int64? = nil) {
            self.type = type
            self.rate = rate
        }
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValueValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
