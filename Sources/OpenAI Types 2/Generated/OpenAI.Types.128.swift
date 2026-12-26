public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseAudioDoneEvent.TypeValue
        public var sequenceNumber: Int64

        public init(sequenceNumber: Int64) {
            self.sequenceNumber = sequenceNumber
            self.type = .responseAudioDone
        }

        private init(type: OpenAI.ResponseAudioDoneEvent.TypeValue, sequenceNumber: Int64) {
            self.type = type
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseAudioDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseAudioDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDone = "response.audio.done"
    }
}
