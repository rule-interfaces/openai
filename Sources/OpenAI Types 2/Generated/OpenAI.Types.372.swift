public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeOutputLogsObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue
        public var logs: String

        public init(logs: String) {
            self.logs = logs
            self.type = .logs
        }

        private init(type: OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue, logs: String) {
            self.type = type
            self.logs = logs
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
