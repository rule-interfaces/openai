public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpointParam: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var ttl: OpenAI.PromptCacheBreakpointParam.Ttl?

        public init(mode: String, ttl: OpenAI.PromptCacheBreakpointParam.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheBreakpointParam {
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
    public struct DirectToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callerId: String

        public init(type: String, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var schema: JSON
        public var description: String?
        public var strict: Bool?

        public init(type: String, name: String, schema: JSON, description: String? = nil, strict: Bool? = nil) {
            self.type = type
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationConfigParam: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.BetaModerationConfigParam.Mode

        public init(mode: OpenAI.BetaModerationConfigParam.Mode) {
            self.mode = mode
        }
    }
}

extension OpenAI.BetaModerationConfigParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case score
        case block
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "score": .score
                case "block": .block
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .score: "score"
            case .block: "block"
            case .other(let value): value
            }
        }
    }
}
