public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseShellCallOutputContentDeltaStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var delta: OpenAI.ShellCallOutputDelta

        public init(sequenceNumber: Int64, itemId: String, outputIndex: Int64, commandIndex: Int64, delta: OpenAI.ShellCallOutputDelta) {
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.type = .responseShellCallOutputContentDelta
        }

        private init(
            type: OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            itemId: String,
            outputIndex: Int64,
            commandIndex: Int64,
            delta: OpenAI.ShellCallOutputDelta
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
        }
    }
}

extension OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallOutputContentDelta = "response.shell_call_output_content.delta"
    }
}
