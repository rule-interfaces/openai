public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseShellCallOutputContentDeltaStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var delta: OpenAI.BetaShellCallOutputDelta
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, itemId: String, outputIndex: Int64, commandIndex: Int64, delta: OpenAI.BetaShellCallOutputDelta, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.agent = agent
            self.type = .responseShellCallOutputContentDelta
        }

        private init(
            type: OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            itemId: String,
            outputIndex: Int64,
            commandIndex: Int64,
            delta: OpenAI.BetaShellCallOutputDelta,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallOutputContentDelta = "response.shell_call_output_content.delta"
    }
}
