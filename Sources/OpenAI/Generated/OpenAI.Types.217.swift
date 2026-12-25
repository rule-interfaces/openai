public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpointConfig: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var ttl: OpenAI.PromptCacheBreakpointConfig.Ttl?

        public init(mode: String, ttl: OpenAI.PromptCacheBreakpointConfig.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheBreakpointConfig {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationPolicyParam: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.ModerationConfigParam?
        public var output: OpenAI.ModerationConfigParam?

        public init(input: OpenAI.ModerationConfigParam? = nil, output: OpenAI.ModerationConfigParam? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProgramsBody: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.AccessProgramsBody.Cyber

        public init(cyber: OpenAI.AccessProgramsBody.Cyber) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.AccessProgramsBody {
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
    public struct MisalignmentErrorDetailsResource: Hashable, Sendable, JSON.Coded {
        public var reviewTarget: String?
        public var errorType: OpenAI.MisalignmentErrorType?
        public var detailedExplanation: String?
        public var steer: OpenAI.MisalignmentSteer?

        public init(reviewTarget: String? = nil, errorType: OpenAI.MisalignmentErrorType? = nil, detailedExplanation: String? = nil, steer: OpenAI.MisalignmentSteer? = nil) {
            self.reviewTarget = reviewTarget
            self.errorType = errorType
            self.detailedExplanation = detailedExplanation
            self.steer = steer
        }
    }
}
