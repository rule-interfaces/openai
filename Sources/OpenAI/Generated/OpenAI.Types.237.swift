public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var arguments: String
        public var id: String?
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var status: OpenAI.FunctionToolCall.Status?
        public var async: Bool?

        public init(
            type: String,
            callId: String,
            name: String,
            arguments: String,
            id: String? = nil,
            caller: OpenAI.ToolCallCaller? = nil,
            namespace: String? = nil,
            status: OpenAI.FunctionToolCall.Status? = nil,
            async: Bool? = nil
        ) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.status = status
            self.async = async
        }
    }
}

extension OpenAI.FunctionToolCall {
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
