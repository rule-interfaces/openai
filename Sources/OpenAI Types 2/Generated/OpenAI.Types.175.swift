public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextUsageDuration: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TranscriptTextUsageDuration.TypeValue
        public var seconds: Double

        public init(seconds: Double) {
            self.seconds = seconds
            self.type = .duration
        }

        private init(type: OpenAI.TranscriptTextUsageDuration.TypeValue, seconds: Double) {
            self.type = type
            self.seconds = seconds
        }
    }
}

extension OpenAI.TranscriptTextUsageDuration.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TranscriptTextUsageDuration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duration
    }
}
