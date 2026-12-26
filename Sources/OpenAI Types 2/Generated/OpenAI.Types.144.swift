public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseShellCallCommandDeltaStreamingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseShellCallCommandDeltaStreamingEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var commandIndex: Int64
        public var delta: String
        public var obfuscation: String?

        public init(sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, delta: String, obfuscation: String? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.obfuscation = obfuscation
            self.type = .responseShellCallCommandDelta
        }

        private init(type: OpenAI.ResponseShellCallCommandDeltaStreamingEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, commandIndex: Int64, delta: String, obfuscation: String?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.commandIndex = commandIndex
            self.delta = delta
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.ResponseShellCallCommandDeltaStreamingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseShellCallCommandDeltaStreamingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseShellCallCommandDelta = "response.shell_call_command.delta"
    }
}
