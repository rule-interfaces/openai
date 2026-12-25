public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var serverLabel: String
        public var name: String
        public var arguments: JSON
        public var status: OpenAI.McpCallItemResource.Status
        public var output: JSON?
        public var error: JSON?

        public init(type: String, id: String, turnId: String, serverLabel: String, name: String, arguments: JSON, status: OpenAI.McpCallItemResource.Status, output: JSON? = nil, error: JSON? = nil) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.status = status
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI.McpCallItemResource {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.ComputerUseCallItemResource.Status
        public var title: String?
        public var output: OpenAI.ComputerScreenshotResource?

        public init(type: String, id: String, turnId: String, status: OpenAI.ComputerUseCallItemResource.Status, title: String? = nil, output: OpenAI.ComputerScreenshotResource? = nil) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.title = title
            self.output = output
        }
    }
}

extension OpenAI.ComputerUseCallItemResource {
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
