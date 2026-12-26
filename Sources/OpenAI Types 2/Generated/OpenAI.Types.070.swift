public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    public indirect enum RealtimeAudioFormatsForm: Hashable, Sendable, Form.Coded {
        case pcmAudioFormat(OpenAI.RealtimeAudioFormatsForm.PcmAudioFormat)
        case pcmuAudioFormat(OpenAI.RealtimeAudioFormatsForm.PcmuAudioFormat)
        case pcmaAudioFormat(OpenAI.RealtimeAudioFormatsForm.PcmaAudioFormat)
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.PcmAudioFormat.fields, node) { return .pcmAudioFormat(value) }
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.PcmuAudioFormat.fields, node) { return .pcmuAudioFormat(value) }
                if let value = OpenAI.read(OpenAI.RealtimeAudioFormatsForm.PcmaAudioFormat.fields, node) { return .pcmaAudioFormat(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .pcmAudioFormat(let value): try OpenAI.RealtimeAudioFormatsForm.PcmAudioFormat.fields.serialize(value, into: &node)
                case .pcmuAudioFormat(let value): try OpenAI.RealtimeAudioFormatsForm.PcmuAudioFormat.fields.serialize(value, into: &node)
                case .pcmaAudioFormat(let value): try OpenAI.RealtimeAudioFormatsForm.PcmaAudioFormat.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct PcmAudioFormat: Hashable, Sendable, Form.Coded {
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
    public struct PcmuAudioFormat: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.RealtimeAudioFormatsForm {
    @Form(keys: .snake, arrays: .repeated)
    public struct PcmaAudioFormat: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
