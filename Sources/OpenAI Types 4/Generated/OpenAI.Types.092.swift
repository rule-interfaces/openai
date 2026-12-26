public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64
        public var logprobs: [OpenAI.ResponseLogProb]

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64, logprobs: [OpenAI.ResponseLogProb]) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.type = .responseOutputTextDelta
        }

        private init(type: OpenAI.ResponseTextDeltaEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64, logprobs: [OpenAI.ResponseLogProb]) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.ResponseTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDelta = "response.output_text.delta"
    }
}
