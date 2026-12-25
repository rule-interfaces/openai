public import JSON
public import JSON_Macros

extension OpenAI {
    public enum EnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case environmentResourceNone(OpenAI.EnvironmentResourceNone)
        indirect case environmentResourceOpenaiHosted(OpenAI.EnvironmentResourceOpenaiHosted)
        indirect case environmentResourceSelfHosted(OpenAI.EnvironmentResourceSelfHosted)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("openai_hosted") { return .environmentResourceOpenaiHosted(try OpenAI.EnvironmentResourceOpenaiHosted.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("self_hosted") { return .environmentResourceSelfHosted(try OpenAI.EnvironmentResourceSelfHosted.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("none") { return .environmentResourceNone(try OpenAI.EnvironmentResourceNone.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .environmentResourceNone(let value): try OpenAI.EnvironmentResourceNone.coder.json(value)
                    case .environmentResourceOpenaiHosted(let value): try OpenAI.EnvironmentResourceOpenaiHosted.coder.json(value)
                    case .environmentResourceSelfHosted(let value): try OpenAI.EnvironmentResourceSelfHosted.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSessionReasoningParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.UpdateSessionReasoningParam.Effort?

        public init(effort: OpenAI.UpdateSessionReasoningParam.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.UpdateSessionReasoningParam {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case persistent
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                case "persistent": .persistent
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .persistent: "persistent"
            case .other(let value): value
            }
        }
    }
}
