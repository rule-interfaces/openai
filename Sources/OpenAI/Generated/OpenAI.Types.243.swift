public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var action: OpenAI.FunctionShellActionParam
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionShellCallItemParam.Status?
        public var environment: OpenAI.FunctionShellCallItemParam.Environment?

        public init(
            callId: String,
            type: String,
            action: OpenAI.FunctionShellActionParam,
            id: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionShellCallItemParam.Status? = nil,
            environment: OpenAI.FunctionShellCallItemParam.Environment? = nil
        ) {
            self.callId = callId
            self.type = type
            self.action = action
            self.id = id
            self.caller = caller
            self.status = status
            self.environment = environment
        }
    }
}

extension OpenAI.FunctionShellCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.FunctionShellCallItemParam {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case localEnvironmentParam(OpenAI.LocalEnvironmentParam)
        indirect case containerReferenceParam(OpenAI.ContainerReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("container_reference") { return .containerReferenceParam(try OpenAI.ContainerReferenceParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("local") { return .localEnvironmentParam(try OpenAI.LocalEnvironmentParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .localEnvironmentParam(let value): try OpenAI.LocalEnvironmentParam.coder.json(value)
                    case .containerReferenceParam(let value): try OpenAI.ContainerReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
