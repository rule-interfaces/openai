public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentTimeReminder: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var currentTime: String

        public init(type: String, id: String, currentTime: String) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String

        public init(type: String, id: String, callId: String) {
            self.type = type
            self.id = id
            self.callId = callId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var output: String

        public init(type: String, id: String, callId: String, output: String) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallResource: Hashable, Sendable, JSON.Coded {
        public var type: String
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
            type: String,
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

extension OpenAI.CustomToolCallResource {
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
