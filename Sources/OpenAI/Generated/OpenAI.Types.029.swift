public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackgroundOptionsParam: Hashable, Sendable, JSON.Coded {
        public var completionWindow: OpenAI.BackgroundOptionsParam.CompletionWindow?
        public var continuationId: String?

        public init(completionWindow: OpenAI.BackgroundOptionsParam.CompletionWindow? = nil, continuationId: String? = nil) {
            self.completionWindow = completionWindow
            self.continuationId = continuationId
        }
    }
}

extension OpenAI.BackgroundOptionsParam {
    public enum CompletionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case soonest
        case _2H
        case _8H
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "soonest": .soonest
                case "2h": ._2H
                case "8h": ._8H
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .soonest: "soonest"
            case ._2H: "2h"
            case ._8H: "8h"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.AccessProgramsParam.Cyber?

        public init(cyber: OpenAI.AccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.AccessProgramsParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "daybreak_blue": .daybreakBlue
                case "daybreak_red": .daybreakRed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .daybreakBlue: "daybreak_blue"
            case .daybreakRed: "daybreak_red"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageRoutingParam: Hashable, Sendable, JSON.Coded {
        public var routingKey: String?

        public init(routingKey: String? = nil) {
            self.routingKey = routingKey
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsePromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: OpenAI.ResponsePromptCacheOptionsParam.Ttl?
        public var mode: OpenAI.ResponsePromptCacheOptionsParam.Mode?
        public var prewarm: Bool?
        public var comparisonResponseId: String?

        public init(ttl: OpenAI.ResponsePromptCacheOptionsParam.Ttl? = nil, mode: OpenAI.ResponsePromptCacheOptionsParam.Mode? = nil, prewarm: Bool? = nil, comparisonResponseId: String? = nil) {
            self.ttl = ttl
            self.mode = mode
            self.prewarm = prewarm
            self.comparisonResponseId = comparisonResponseId
        }
    }
}

extension OpenAI.ResponsePromptCacheOptionsParam {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _30M
        case _12H
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "30m": ._30M
                case "12h": ._12H
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._30M: "30m"
            case ._12H: "12h"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ResponsePromptCacheOptionsParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case implicit
        case explicit
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "implicit": .implicit
                case "explicit": .explicit
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .implicit: "implicit"
            case .explicit: "explicit"
            case .other(let value): value
            }
        }
    }
}
