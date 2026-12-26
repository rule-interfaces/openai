public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRateConditionParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ErrorRateConditionParams.TypeValue
        public var threshold: Double
        public var windowSeconds: Int64
        public var statusClass: OpenAI.ErrorRateConditionParams.StatusClass?
        public var statusCodes: [Int64]?

        public init(threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateConditionParams.StatusClass? = nil, statusCodes: [Int64]? = nil) {
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
            self.type = .errorRate
        }

        private init(type: OpenAI.ErrorRateConditionParams.TypeValue, threshold: Double, windowSeconds: Int64, statusClass: OpenAI.ErrorRateConditionParams.StatusClass?, statusCodes: [Int64]?) {
            self.type = type
            self.threshold = threshold
            self.windowSeconds = windowSeconds
            self.statusClass = statusClass
            self.statusCodes = statusCodes
        }
    }
}

extension OpenAI.ErrorRateConditionParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ErrorRateConditionParams.StatusClass {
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

extension OpenAI.ErrorRateConditionParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorRate = "error_rate"
    }
}

extension OpenAI.ErrorRateConditionParams {
    public enum StatusClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case _4Xx
        case _5Xx
        case other(String)
    }
}
