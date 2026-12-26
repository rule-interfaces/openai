public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseShellCallCommandDeltaStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var delta: String
        public var agent: OpenAI.BetaAgentTag?
        public var obfuscation: String?

        public init(sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, delta: String, agent: OpenAI.BetaAgentTag? = nil, obfuscation: String? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.agent = agent
            self.obfuscation = obfuscation
            self.type = .responseShellCallCommandDelta
        }

        private init(
            type: OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            outputIndex: Int64,
            commandIndex: Int64,
            delta: String,
            agent: OpenAI.BetaAgentTag?,
            obfuscation: String?
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.agent = agent
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallCommandDelta = "response.shell_call_command.delta"
    }
}
