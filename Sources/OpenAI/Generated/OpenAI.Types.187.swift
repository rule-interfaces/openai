public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.FunctionShellToolParam.Environment?
        public var allowedCallers: [OpenAI.FunctionShellToolParam.AllowedCallers]?

        public init(type: String, environment: OpenAI.FunctionShellToolParam.Environment? = nil, allowedCallers: [OpenAI.FunctionShellToolParam.AllowedCallers]? = nil) {
            self.type = type
            self.environment = environment
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.FunctionShellToolParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case containerAutoParam(OpenAI.ContainerAutoParam)
        indirect case localEnvironmentParam(OpenAI.LocalEnvironmentParam)
        indirect case containerReferenceParam(OpenAI.ContainerReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("container_reference") { return .containerReferenceParam(try OpenAI.ContainerReferenceParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("container_auto") { return .containerAutoParam(try OpenAI.ContainerAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("local") { return .localEnvironmentParam(try OpenAI.LocalEnvironmentParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .containerAutoParam(let value): try OpenAI.ContainerAutoParam.coder.json(value)
                    case .localEnvironmentParam(let value): try OpenAI.LocalEnvironmentParam.coder.json(value)
                    case .containerReferenceParam(let value): try OpenAI.ContainerReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.FunctionShellToolParam {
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
