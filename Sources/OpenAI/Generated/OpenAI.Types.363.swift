public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var output: OpenAI.BetaFunctionToolCallOutputResource.Output
        public var status: OpenAI.BetaFunctionToolCallOutputResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var createdBy: String?

        public init(
            id: String,
            type: String,
            output: OpenAI.BetaFunctionToolCallOutputResource.Output,
            status: OpenAI.BetaFunctionToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.type = type
            self.output = output
            self.status = status
            self.agent = agent
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaFunctionToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionAndCustomToolCallOutput])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaFunctionToolCallOutputResource {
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
