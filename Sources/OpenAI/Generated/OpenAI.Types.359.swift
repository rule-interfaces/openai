public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproximateLocation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(type: String, country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoningParam: Hashable, Sendable, JSON.Coded {
        public var deadline: String

        public init(deadline: String) {
            self.deadline = deadline
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var output: OpenAI.FunctionToolCallOutput.Output
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionToolCallOutput.Status?

        public init(
            type: String,
            output: OpenAI.FunctionToolCallOutput.Output,
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionToolCallOutput.Status? = nil
        ) {
            self.type = type
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.FunctionToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.FunctionToolCallOutput {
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
