public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var name: String
        public var input: String
        public let type: OpenAI.DecisionInputCustomToolCall.TypeValue
        public var id: String?
        public var namespace: String?
        public var status: OpenAI.DecisionInputCustomToolCall.Status?

        public init(callId: String, name: String, input: String, id: String? = nil, namespace: String? = nil, status: OpenAI.DecisionInputCustomToolCall.Status? = nil) {
            self.callId = callId
            self.name = name
            self.input = input
            self.id = id
            self.namespace = namespace
            self.status = status
            self.type = .customToolCall
        }

        private init(
            callId: String,
            name: String,
            input: String,
            type: OpenAI.DecisionInputCustomToolCall.TypeValue,
            id: String?,
            namespace: String?,
            status: OpenAI.DecisionInputCustomToolCall.Status?
        ) {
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

extension OpenAI.DecisionInputCustomToolCall.Status {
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

extension OpenAI.DecisionInputCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputCustomToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.DecisionInputCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
