public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var summary: [OpenAI.SummaryTextResource]
        public var status: OpenAI.ReasoningItemResource.Status?

        public init(type: String, id: String, turnId: String, summary: [OpenAI.SummaryTextResource], status: OpenAI.ReasoningItemResource.Status? = nil) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.summary = summary
            self.status = status
        }
    }
}

extension OpenAI.ReasoningItemResource {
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
    public struct FunctionCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var callId: String
        public var name: String
        public var arguments: JSON
        public var status: OpenAI.FunctionCallItemResource.Status

        public init(type: String, id: String, turnId: String, callId: String, name: String, arguments: JSON, status: OpenAI.FunctionCallItemResource.Status) {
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

extension OpenAI.FunctionCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .failed: "failed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
