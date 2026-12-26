public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolCallResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.FunctionToolCallResource.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var status: OpenAI.FunctionToolCallResource.Status
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var async: Bool?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            name: String,
            arguments: String,
            status: OpenAI.FunctionToolCallResource.Status,
            caller: OpenAI.ToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
            self.type = .functionCall
        }

        private init(
            id: String,
            type: OpenAI.FunctionToolCallResource.TypeValue,
            callId: String,
            name: String,
            arguments: String,
            status: OpenAI.FunctionToolCallResource.Status,
            caller: OpenAI.ToolCallCaller?,
            namespace: String?,
            async: Bool?,
            createdBy: String?
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionToolCallResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionToolCallResource.Status {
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

extension OpenAI.FunctionToolCallResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenAI.FunctionToolCallResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
