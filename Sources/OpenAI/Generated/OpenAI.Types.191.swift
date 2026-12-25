public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseVideoReadTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.ResponseVideoReadTool.Execution

        public init(type: String, execution: OpenAI.ResponseVideoReadTool.Execution) {
            self.type = type
            self.execution = execution
        }
    }
}

extension OpenAI.ResponseVideoReadTool {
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
    public enum ReasoningModeEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ReasoningModeEnum.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("standard"), .string("pro")].contains(json) { return .choice(try OpenAI.ReasoningModeEnum.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.ReasoningModeEnum.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ReasoningModeEnum {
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
    public struct ExperimentalReasoningParam: Hashable, Sendable, JSON.Coded {
        public var persistent: OpenAI.PersistentReasoningParam?

        public init(persistent: OpenAI.PersistentReasoningParam? = nil) {
            self.persistent = persistent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedImageOptions: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.ResolvedImageOptions.ContextCompression

        public init(contextCompression: OpenAI.ResolvedImageOptions.ContextCompression) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.ResolvedImageOptions {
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
