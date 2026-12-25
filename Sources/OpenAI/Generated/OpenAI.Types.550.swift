public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTypeParam: Hashable, Sendable, JSON.Coded {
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
    public struct BetaWaitParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputTimeoutOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputExitOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var exitCode: Int64

        public init(type: String, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPProtocolError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: Int64
        public var message: String

        public init(type: String, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolExecutionError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: JSON

        public init(type: String, content: JSON) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaHTTPError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: Int64
        public var message: String

        public init(type: String, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReplaceToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var replace: [OpenAI.BetaConfigurationToolEntry]

        public init(replace: [OpenAI.BetaConfigurationToolEntry]) {
            self.replace = replace
        }
    }
}
