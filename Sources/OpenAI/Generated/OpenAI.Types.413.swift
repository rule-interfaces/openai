public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellAction: Hashable, Sendable, JSON.Coded {
        public var commands: [String]
        public var timeoutMs: Int64?
        public var maxOutputLength: Int64?

        public init(commands: [String], timeoutMs: Int64? = nil, maxOutputLength: Int64? = nil) {
            self.commands = commands
            self.timeoutMs = timeoutMs
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerReferenceResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var containerId: String

        public init(type: String, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputContent: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: OpenAI.FunctionShellCallOutputContent.Outcome
        public var createdBy: String?

        public init(stdout: String, stderr: String, outcome: OpenAI.FunctionShellCallOutputContent.Outcome, createdBy: String? = nil) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionShellCallOutputContent {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallOutputTimeoutOutcome(OpenAI.FunctionShellCallOutputTimeoutOutcome)
        indirect case functionShellCallOutputExitOutcome(OpenAI.FunctionShellCallOutputExitOutcome)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("exit") { return .functionShellCallOutputExitOutcome(try OpenAI.FunctionShellCallOutputExitOutcome.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("timeout") { return .functionShellCallOutputTimeoutOutcome(try OpenAI.FunctionShellCallOutputTimeoutOutcome.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .functionShellCallOutputTimeoutOutcome(let value): try OpenAI.FunctionShellCallOutputTimeoutOutcome.coder.json(value)
                    case .functionShellCallOutputExitOutcome(let value): try OpenAI.FunctionShellCallOutputExitOutcome.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
