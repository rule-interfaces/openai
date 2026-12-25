public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvgUsage: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64
        public var reasoningTokens: Int64

        public init(model: String, inputTokens: Int64, outputTokens: Int64, totalTokens: Int64, reasoningTokens: Int64) {
            self.model = model
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenAI {
    public enum ModelIdsLive: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ModelIdsLive.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("gpt-live-1"), .string("gpt-live-1.1"), .string("gpt-live-1.2")].contains(json) {
                        return .choice(try OpenAI.ModelIdsLive.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.ModelIdsLive.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ModelIdsLive {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gptLiveminusOne
        case gptLiveminusOne1
        case gptLiveminusOne2
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "gpt-live-1": .gptLiveminusOne
                case "gpt-live-1.1": .gptLiveminusOne1
                case "gpt-live-1.2": .gptLiveminusOne2
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gptLiveminusOne: "gpt-live-1"
            case .gptLiveminusOne1: "gpt-live-1.1"
            case .gptLiveminusOne2: "gpt-live-1.2"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMediaSessionAudioParam: Hashable, Sendable, JSON.Coded {
        public var output: OpenAI.LiveInitialSessionAudioOutputParam?

        public init(output: OpenAI.LiveInitialSessionAudioOutputParam? = nil) {
            self.output = output
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveClientDelegationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var acknowledgementDelayMs: Int64?

        public init(type: String, acknowledgementDelayMs: Int64? = nil) {
            self.type = type
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}
