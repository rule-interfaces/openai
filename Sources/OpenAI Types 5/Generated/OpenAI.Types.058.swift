public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseShellCallOutputContentDoneStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseShellCallOutputContentDoneStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var output: [OpenAI.FunctionShellCallOutputContent]

        public init(sequenceNumber: Int64, itemId: String, outputIndex: Int64, commandIndex: Int64, output: [OpenAI.FunctionShellCallOutputContent]) {
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.output = output
            self.type = .responseShellCallOutputContentDone
        }

        private init(
            type: OpenAI.ResponseShellCallOutputContentDoneStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            itemId: String,
            outputIndex: Int64,
            commandIndex: Int64,
            output: [OpenAI.FunctionShellCallOutputContent]
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.output = output
        }
    }
}

extension OpenAI.ResponseShellCallOutputContentDoneStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseShellCallOutputContentDoneStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallOutputContentDone = "response.shell_call_output_content.done"
    }
}
