public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var text: String
        public var sequenceNumber: Int64
        public var logprobs: [OpenAI.ResponseLogProb]

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64, logprobs: [OpenAI.ResponseLogProb]) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.type = .responseOutputTextDone
        }

        private init(type: OpenAI.ResponseTextDoneEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64, logprobs: [OpenAI.ResponseLogProb]) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
        }
    }
}

extension OpenAI.ResponseTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDone = "response.output_text.done"
    }
}
