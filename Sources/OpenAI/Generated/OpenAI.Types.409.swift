public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenToolCallError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var message: String
        public var code: String?
        public var param: String?
        public var moderationDetails: OpenAI.ImageGenToolCallModerationDetails?

        public init(type: String, message: String, code: String? = nil, param: String? = nil, moderationDetails: OpenAI.ImageGenToolCallModerationDetails? = nil) {
            self.type = type
            self.message = message
            self.code = code
            self.param = param
            self.moderationDetails = moderationDetails
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterOutputLogs: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var logs: String

        public init(type: String, logs: String) {
            self.type = type
            self.logs = logs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterOutputImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String

        public init(type: String, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellActionParam: Hashable, Sendable, JSON.Coded {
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
    public struct FunctionShellCallOutputContentParam: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: OpenAI.FunctionShellCallOutputOutcomeParam

        public init(stdout: String, stderr: String, outcome: OpenAI.FunctionShellCallOutputOutcomeParam) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
        }
    }
}
