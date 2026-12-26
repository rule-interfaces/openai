public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellToolParam.TypeValue
        public var environment: OpenAI.BetaFunctionShellToolParam.Environment?
        public var allowedCallers: [OpenAI.BetaFunctionShellToolParam.AllowedCallers]?

        public init(environment: OpenAI.BetaFunctionShellToolParam.Environment? = nil, allowedCallers: [OpenAI.BetaFunctionShellToolParam.AllowedCallers]? = nil) {
            self.environment = environment
            self.allowedCallers = allowedCallers
            self.type = .shell
        }

        private init(
            type: OpenAI.BetaFunctionShellToolParam.TypeValue,
            environment: OpenAI.BetaFunctionShellToolParam.Environment?,
            allowedCallers: [OpenAI.BetaFunctionShellToolParam.AllowedCallers]?
        ) {
            self.type = type
            self.environment = environment
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaFunctionShellToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellToolParam.Environment {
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

extension OpenAI.BetaFunctionShellToolParam.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaFunctionShellToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}

extension OpenAI.BetaFunctionShellToolParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case betaContainerAutoParam(OpenAI.BetaContainerAutoParam)
        indirect case betaLocalEnvironmentParam(OpenAI.BetaLocalEnvironmentParam)
        indirect case betaContainerReferenceParam(OpenAI.BetaContainerReferenceParam)
        case other(JSON)
    }
}

extension OpenAI.BetaFunctionShellToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
