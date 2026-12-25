public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var name: String
        public var input: String
        public var type: String
        public var id: String?
        public var namespace: String?
        public var status: OpenAI.DecisionInputCustomToolCall.Status?

        public init(callId: String, name: String, input: String, type: String, id: String? = nil, namespace: String? = nil, status: OpenAI.DecisionInputCustomToolCall.Status? = nil) {
            self.callId = callId
            self.name = name
            self.input = input
            self.type = type
            self.id = id
            self.namespace = namespace
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputCustomToolCall {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenAI.DecisionInputToolOutputContent
        public var type: String
        public var id: String?
        public var status: OpenAI.DecisionInputCustomToolCallOutput.Status?

        public init(callId: String, output: OpenAI.DecisionInputToolOutputContent, type: String, id: String? = nil, status: OpenAI.DecisionInputCustomToolCallOutput.Status? = nil) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputCustomToolCallOutput {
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
