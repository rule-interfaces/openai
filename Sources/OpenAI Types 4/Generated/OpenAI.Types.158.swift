public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolCallResource.TypeValue
        public var id: String
        public var callId: String
        public var name: String
        public var input: String
        public var status: OpenAI.CustomToolCallResource.Status
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var async: Bool?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            name: String,
            input: String,
            status: OpenAI.CustomToolCallResource.Status,
            caller: OpenAI.ToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
            self.type = .customToolCall
        }

        private init(
            type: OpenAI.CustomToolCallResource.TypeValue,
            id: String,
            callId: String,
            name: String,
            input: String,
            status: OpenAI.CustomToolCallResource.Status,
            caller: OpenAI.ToolCallCaller?,
            namespace: String?,
            async: Bool?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.CustomToolCallResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolCallResource.Status {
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

extension OpenAI.CustomToolCallResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}

extension OpenAI.CustomToolCallResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
