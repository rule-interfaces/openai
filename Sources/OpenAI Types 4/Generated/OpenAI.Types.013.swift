public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum VoiceIdsOrCustomVoice: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.VoiceIdsShared)
        indirect case object(OpenAI.VoiceIdsOrCustomVoice.Object)
        case other(JSON)
    }
}

extension OpenAI.VoiceIdsOrCustomVoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["id"]) { return .object(try OpenAI.VoiceIdsOrCustomVoice.Object.coder.parse(json: json)) }
                if true { return .any(try OpenAI.VoiceIdsShared.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.VoiceIdsShared.coder.json(value)
                case .object(let value): try OpenAI.VoiceIdsOrCustomVoice.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VoiceIdsOrCustomVoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
