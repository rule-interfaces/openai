public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerCallSafetyCheckParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var code: String?
        public var message: String?

        public init(id: String, code: String? = nil, message: String? = nil) {
            self.id = id
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerScreenshotImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String?
        public var fileId: String?

        public init(type: String, imageUrl: String? = nil, fileId: String? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCodeInterpreterOutputLogs: Hashable, Sendable, JSON.Coded {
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
    public struct BetaCodeInterpreterOutputImage: Hashable, Sendable, JSON.Coded {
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
    public struct BetaFunctionShellAction: Hashable, Sendable, JSON.Coded {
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
    public struct BetaLocalEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerReferenceResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var containerId: String

        public init(type: String, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}
