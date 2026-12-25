public import JSON
public import JSON_Macros

extension OpenAI {
    public enum CreateSessionInputParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.CreateSessionItemParam])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.CreateSessionItemParam.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.CreateSessionItemParam.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProgramsParam2: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.AccessProgramsParam2.Cyber?

        public init(cyber: OpenAI.AccessProgramsParam2.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.AccessProgramsParam2 {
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
    public struct PromptCacheOptionsParam2: Hashable, Sendable, JSON.Coded {
        public var ttl: OpenAI.PromptCacheOptionsParam2.Ttl?

        public init(ttl: OpenAI.PromptCacheOptionsParam2.Ttl? = nil) {
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheOptionsParam2 {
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
    public struct SessionStreamOptionsParam: Hashable, Sendable, JSON.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}
