public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenToolCallModerationDetails: Hashable, Sendable, JSON.Coded {
        public var moderationStage: OpenAI.ImageGenToolCallModerationDetails.ModerationStage
        public var categories: [String]

        public init(moderationStage: OpenAI.ImageGenToolCallModerationDetails.ModerationStage, categories: [String]) {
            self.moderationStage = moderationStage
            self.categories = categories
        }
    }
}

extension OpenAI.ImageGenToolCallModerationDetails {
    public enum ModerationStage: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case input
        case output
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "input": .input
                case "output": .output
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .input: "input"
            case .output: "output"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum FunctionShellCallOutputOutcomeParam: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallOutputTimeoutOutcomeParam(OpenAI.FunctionShellCallOutputTimeoutOutcomeParam)
        indirect case functionShellCallOutputExitOutcomeParam(OpenAI.FunctionShellCallOutputExitOutcomeParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("exit") { return .functionShellCallOutputExitOutcomeParam(try OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("timeout") {
                        return .functionShellCallOutputTimeoutOutcomeParam(try OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .functionShellCallOutputTimeoutOutcomeParam(let value): try OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.json(value)
                    case .functionShellCallOutputExitOutcomeParam(let value): try OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
