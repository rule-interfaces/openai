public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCodeInterpreterOutputLogs: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCodeInterpreterOutputLogs.TypeValue
        public var logs: String

        public init(logs: String) {
            self.logs = logs
            self.type = .logs
        }

        private init(type: OpenAI.BetaCodeInterpreterOutputLogs.TypeValue, logs: String) {
            self.type = type
            self.logs = logs
        }
    }
}

extension OpenAI.BetaCodeInterpreterOutputLogs.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCodeInterpreterOutputLogs {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
