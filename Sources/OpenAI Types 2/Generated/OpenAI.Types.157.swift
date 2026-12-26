public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseImageGenCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseImageGenCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var itemId: String

        public init(outputIndex: Int64, sequenceNumber: Int64, itemId: String) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.type = .responseImageGenerationCallCompleted
        }

        private init(type: OpenAI.ResponseImageGenCallCompletedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, itemId: String) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
        }
    }
}

extension OpenAI.ResponseImageGenCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseImageGenCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallCompleted = "response.image_generation_call.completed"
    }
}
