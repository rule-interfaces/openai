public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandExecutionItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var command: String
        public var status: OpenAI.CommandExecutionItemResource.Status
        public var cwd: String?
        public var output: String?
        public var exitCode: Int64?
        public var durationMs: Int64?

        public init(
            type: String,
            id: String,
            turnId: String,
            command: String,
            status: OpenAI.CommandExecutionItemResource.Status,
            cwd: String? = nil,
            output: String? = nil,
            exitCode: Int64? = nil,
            durationMs: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.command = command
            self.status = status
            self.cwd = cwd
            self.output = output
            self.exitCode = exitCode
            self.durationMs = durationMs
        }
    }
}

extension OpenAI.CommandExecutionItemResource {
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
