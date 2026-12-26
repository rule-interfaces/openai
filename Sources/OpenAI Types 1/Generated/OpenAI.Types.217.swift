public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ClockCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var output: String

        public init(id: String, callId: String, output: String) {
            self.id = id
            self.callId = callId
            self.output = output
            self.type = .clockCallOutput
        }

        private init(type: OpenAI.ClockCallOutput.TypeValue, id: String, callId: String, output: String) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
        }
    }
}

extension OpenAI.ClockCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClockCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCallOutput = "clock_call_output"
    }
}
