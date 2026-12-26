public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputFunctionCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var name: String
        public var arguments: String
        public let type: OpenAI.DecisionInputFunctionCall.TypeValue
        public var id: String?
        public var namespace: String?
        public var status: OpenAI.DecisionInputFunctionCall.Status?

        public init(callId: String, name: String, arguments: String, id: String? = nil, namespace: String? = nil, status: OpenAI.DecisionInputFunctionCall.Status? = nil) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.namespace = namespace
            self.status = status
            self.type = .functionCall
        }

        private init(
            callId: String,
            name: String,
            arguments: String,
            type: OpenAI.DecisionInputFunctionCall.TypeValue,
            id: String?,
            namespace: String?,
            status: OpenAI.DecisionInputFunctionCall.Status?
        ) {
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

extension OpenAI.DecisionInputFunctionCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.DecisionInputFunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputFunctionCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.DecisionInputFunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
