public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var callId: String
        public var name: String
        public var arguments: JSON
        public var status: OpenAI.FunctionCallItemResource.Status

        public init(id: String, turnId: String, callId: String, name: String, arguments: JSON, status: OpenAI.FunctionCallItemResource.Status) {
            self.id = id
            self.turnId = turnId
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
            self.type = .functionCall
        }

        private init(type: OpenAI.FunctionCallItemResource.TypeValue, id: String, turnId: String, callId: String, name: String, arguments: JSON, status: OpenAI.FunctionCallItemResource.Status) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.status = status
        }
    }
}

extension OpenAI.FunctionCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionCallItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.FunctionCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenAI.FunctionCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
