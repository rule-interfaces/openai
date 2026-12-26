public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject.TypeValue
        public var logs: String?

        public init(index: Int64, logs: String? = nil) {
            self.index = index
            self.logs = logs
            self.type = .logs
        }

        private init(index: Int64, type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject.TypeValue, logs: String?) {
            self.index = index
            self.type = type
            self.logs = logs
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
