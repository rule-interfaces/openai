public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionToolCall.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var id: String?
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var status: OpenAI.FunctionToolCall.Status?
        public var async: Bool?

        public init(
            callId: String,
            name: String,
            arguments: String,
            id: String? = nil,
            caller: OpenAI.ToolCallCaller? = nil,
            namespace: String? = nil,
            status: OpenAI.FunctionToolCall.Status? = nil,
            async: Bool? = nil
        ) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.status = status
            self.async = async
            self.type = .functionCall
        }

        private init(
            type: OpenAI.FunctionToolCall.TypeValue,
            callId: String,
            name: String,
            arguments: String,
            id: String?,
            caller: OpenAI.ToolCallCaller?,
            namespace: String?,
            status: OpenAI.FunctionToolCall.Status?,
            async: Bool?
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

extension OpenAI.FunctionToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionToolCall.Status {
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

extension OpenAI.FunctionToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenAI.FunctionToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
