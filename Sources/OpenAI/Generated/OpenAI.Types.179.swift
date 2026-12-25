public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseVideoReadTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.BetaResponseVideoReadTool.Execution

        public init(type: String, execution: OpenAI.BetaResponseVideoReadTool.Execution) {
            self.type = type
            self.execution = execution
        }
    }
}

extension OpenAI.BetaResponseVideoReadTool {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum BetaReasoningModeEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.BetaReasoningModeEnum.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("standard"), .string("pro")].contains(json) { return .choice(try OpenAI.BetaReasoningModeEnum.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.BetaReasoningModeEnum.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaReasoningModeEnum {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case pro
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "pro": .pro
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .pro: "pro"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaExperimentalReasoningParam: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.BetaPersistentReasoningParam?

        public init(persistent: OpenAI.BetaPersistentReasoningParam? = nil) {
            self.persistent = persistent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResolvedImageOptions: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.BetaResolvedImageOptions.ContextCompression

        public init(contextCompression: OpenAI.BetaResolvedImageOptions.ContextCompression) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.BetaResolvedImageOptions {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
