public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateMeasurement: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ErrorRateMeasurement.TypeValue
        public var value: Double
        public var threshold: Double
        public var requestCount: Int64
        public var errorCount: Int64

        public init(value: Double, threshold: Double, requestCount: Int64, errorCount: Int64) {
            self.value = value
            self.threshold = threshold
            self.requestCount = requestCount
            self.errorCount = errorCount
            self.type = .errorRate
        }

        private init(type: OpenAI.ErrorRateMeasurement.TypeValue, value: Double, threshold: Double, requestCount: Int64, errorCount: Int64) {
            self.type = type
            self.value = value
            self.threshold = threshold
            self.requestCount = requestCount
            self.errorCount = errorCount
        }
    }
}

extension OpenAI.ErrorRateMeasurement.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ErrorRateMeasurement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorRate = "error_rate"
    }
}
