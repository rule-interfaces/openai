public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseShellCallCommandAddedStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseShellCallCommandAddedStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var command: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, command: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.command = command
            self.agent = agent
            self.type = .responseShellCallCommandAdded
        }

        private init(
            type: OpenAI.BetaResponseShellCallCommandAddedStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            outputIndex: Int64,
            commandIndex: Int64,
            command: String,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.command = command
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseShellCallCommandAddedStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseShellCallCommandAddedStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallCommandAdded = "response.shell_call_command.added"
    }
}
