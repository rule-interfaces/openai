public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseConversation: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseAudioDeltaEvent.TypeValue
        public var sequenceNumber: Int64
        public var delta: String

        public init(sequenceNumber: Int64, delta: String) {
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.type = .responseAudioDelta
        }

        private init(type: OpenAI.ResponseAudioDeltaEvent.TypeValue, sequenceNumber: Int64, delta: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.delta = delta
        }
    }
}

extension OpenAI.ResponseAudioDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseAudioDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDelta = "response.audio.delta"
    }
}
