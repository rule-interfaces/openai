public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveHostedShellToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.LiveHostedShellToolInputParam.Environment?

        public init(type: String, environment: OpenAI.LiveHostedShellToolInputParam.Environment? = nil) {
            self.type = type
            self.environment = environment
        }
    }
}

extension OpenAI.LiveHostedShellToolInputParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case liveHostedShellContainerAutoParam(OpenAI.LiveHostedShellContainerAutoParam)
        indirect case liveContainerReferenceParam(OpenAI.LiveContainerReferenceParam)
        indirect case liveLocalEnvironmentParam(OpenAI.LiveLocalEnvironmentParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("container_reference") { return .liveContainerReferenceParam(try OpenAI.LiveContainerReferenceParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("container_auto") { return .liveHostedShellContainerAutoParam(try OpenAI.LiveHostedShellContainerAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("local") { return .liveLocalEnvironmentParam(try OpenAI.LiveLocalEnvironmentParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveHostedShellContainerAutoParam(let value): try OpenAI.LiveHostedShellContainerAutoParam.coder.json(value)
                    case .liveContainerReferenceParam(let value): try OpenAI.LiveContainerReferenceParam.coder.json(value)
                    case .liveLocalEnvironmentParam(let value): try OpenAI.LiveLocalEnvironmentParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveImageGenerationToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
