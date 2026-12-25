public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputFunctionCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var name: String
        public var arguments: String
        public var type: String
        public var id: String?
        public var namespace: String?
        public var status: OpenAI.DecisionInputFunctionCall.Status?

        public init(callId: String, name: String, arguments: String, type: String, id: String? = nil, namespace: String? = nil, status: OpenAI.DecisionInputFunctionCall.Status? = nil) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.type = type
            self.id = id
            self.namespace = namespace
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputFunctionCall {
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
    public struct DecisionInputFunctionCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenAI.DecisionInputToolOutputContent
        public var type: String
        public var id: String?
        public var status: OpenAI.DecisionInputFunctionCallOutput.Status?

        public init(callId: String, output: OpenAI.DecisionInputToolOutputContent, type: String, id: String? = nil, status: OpenAI.DecisionInputFunctionCallOutput.Status? = nil) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputFunctionCallOutput {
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
