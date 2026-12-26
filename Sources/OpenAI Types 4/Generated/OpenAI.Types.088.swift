public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseShellCallOutputContentDoneStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var output: [OpenAI.BetaFunctionShellCallOutputContent]
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, itemId: String, outputIndex: Int64, commandIndex: Int64, output: [OpenAI.BetaFunctionShellCallOutputContent], agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.output = output
            self.agent = agent
            self.type = .responseShellCallOutputContentDone
        }

        private init(
            type: OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent.TypeValue,
            sequenceNumber: Int64,
            itemId: String,
            outputIndex: Int64,
            commandIndex: Int64,
            output: [OpenAI.BetaFunctionShellCallOutputContent],
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.output = output
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallOutputContentDone = "response.shell_call_output_content.done"
    }
}
