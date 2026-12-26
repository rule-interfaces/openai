public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentOutputCommandExecutionOutputDelta: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta.TypeValue
        public var eventId: String
        public var sessionId: String
        public var itemId: String
        public var outputIndex: Int64
        public var delta: String
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, itemId: String, outputIndex: Int64, delta: String, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.delta = delta
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentOutputCommandExecutionOutputDelta
        }

        private init(
            type: OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta.TypeValue,
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            delta: String,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.delta = delta
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentOutputCommandExecutionOutputDelta = "agent.output.command_execution_output.delta"
    }
}
