public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandExecutionItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CommandExecutionItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var command: String
        public var status: OpenAI.CommandExecutionItemResource.Status
        public var cwd: String?
        public var output: String?
        public var exitCode: Int64?
        public var durationMs: Int64?

        public init(
            id: String,
            turnId: String,
            command: String,
            status: OpenAI.CommandExecutionItemResource.Status,
            cwd: String? = nil,
            output: String? = nil,
            exitCode: Int64? = nil,
            durationMs: Int64? = nil
        ) {
            self.id = id
            self.turnId = turnId
            self.command = command
            self.status = status
            self.cwd = cwd
            self.output = output
            self.exitCode = exitCode
            self.durationMs = durationMs
            self.type = .commandExecution
        }

        private init(
            type: OpenAI.CommandExecutionItemResource.TypeValue,
            id: String,
            turnId: String,
            command: String,
            status: OpenAI.CommandExecutionItemResource.Status,
            cwd: String?,
            output: String?,
            exitCode: Int64?,
            durationMs: Int64?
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

extension OpenAI.CommandExecutionItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CommandExecutionItemResource.Status {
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

extension OpenAI.CommandExecutionItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commandExecution = "command_execution"
    }
}

extension OpenAI.CommandExecutionItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
