public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var output: OpenAI.ComputerScreenshotImage
        public var status: OpenAI.ComputerToolCallOutputResource.Status
        public var acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            callId: String,
            output: OpenAI.ComputerScreenshotImage,
            status: OpenAI.ComputerToolCallOutputResource.Status,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ComputerToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case incomplete
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "incomplete": .incomplete
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var execution: OpenAI.ToolSearchCall.Execution
        public var arguments: JSON
        public var status: OpenAI.ToolSearchCall.Status
        public var callId: String?
        public var createdBy: String?

        public init(type: String, id: String, execution: OpenAI.ToolSearchCall.Execution, arguments: JSON, status: OpenAI.ToolSearchCall.Status, callId: String? = nil, createdBy: String? = nil) {
            self.type = type
            self.id = id
            self.execution = execution
            self.arguments = arguments
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ToolSearchCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case server
        case client
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "server": .server
                case "client": .client
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .server: "server"
            case .client: "client"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ToolSearchCall {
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
