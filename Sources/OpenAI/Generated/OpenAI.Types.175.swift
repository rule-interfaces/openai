public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.BetaFunctionShellToolParam.Environment?
        public var allowedCallers: [OpenAI.BetaFunctionShellToolParam.AllowedCallers]?

        public init(type: String, environment: OpenAI.BetaFunctionShellToolParam.Environment? = nil, allowedCallers: [OpenAI.BetaFunctionShellToolParam.AllowedCallers]? = nil) {
            self.type = type
            self.environment = environment
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaFunctionShellToolParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case betaContainerAutoParam(OpenAI.BetaContainerAutoParam)
        indirect case betaLocalEnvironmentParam(OpenAI.BetaLocalEnvironmentParam)
        indirect case betaContainerReferenceParam(OpenAI.BetaContainerReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("container_reference") { return .betaContainerReferenceParam(try OpenAI.BetaContainerReferenceParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("container_auto") { return .betaContainerAutoParam(try OpenAI.BetaContainerAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("local") { return .betaLocalEnvironmentParam(try OpenAI.BetaLocalEnvironmentParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaContainerAutoParam(let value): try OpenAI.BetaContainerAutoParam.coder.json(value)
                    case .betaLocalEnvironmentParam(let value): try OpenAI.BetaLocalEnvironmentParam.coder.json(value)
                    case .betaContainerReferenceParam(let value): try OpenAI.BetaContainerReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaFunctionShellToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}
