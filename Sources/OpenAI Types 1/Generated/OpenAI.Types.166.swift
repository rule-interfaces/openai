public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateCondition: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ErrorRateCondition.TypeValue
        public var threshold: Double
        public var windowSeconds: Int64
        public var statusClass: OpenAI.ErrorRateCondition.StatusClass
        public var statusCodes: [Int64]?

        public init(threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateCondition.StatusClass, statusCodes: [Int64]? = nil) {
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
            self.type = .errorRate
        }

        private init(type: OpenAI.ErrorRateCondition.TypeValue, threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateCondition.StatusClass, statusCodes: [Int64]?) {
            self.type = type
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
        }
    }
}

extension OpenAI.ErrorRateCondition.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ErrorRateCondition.StatusClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "4xx": ._4Xx
            case "5xx": ._5Xx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case ._4Xx: "4xx"
        case ._5Xx: "5xx"
        case .other(let value): value
        }
    }
}

extension OpenAI.ErrorRateCondition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorRate = "error_rate"
    }
}

extension OpenAI.ErrorRateCondition {
    public enum StatusClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case _4Xx
        case _5Xx
        case other(String)
    }
}
