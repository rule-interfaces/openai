public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseShellCallCommandDoneStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseShellCallCommandDoneStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var command: String

        public init(sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, command: String) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.command = command
            self.type = .responseShellCallCommandDone
        }

        private init(type: OpenAI.ResponseShellCallCommandDoneStreamingEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, command: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.command = command
        }
    }
}

extension OpenAI.ResponseShellCallCommandDoneStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseShellCallCommandDoneStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallCommandDone = "response.shell_call_command.done"
    }
}
