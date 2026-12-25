public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputComputerUseApprovalRequestResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var requestId: String
        public var response: OpenAI.ComputerUseApprovalResponseParam

        public init(type: String, requestId: String, response: OpenAI.ComputerUseApprovalResponseParam) {
            self.type = type
            self.requestId = requestId
            self.response = response
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputMessage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var input: [OpenAI.InputMessageParam]

        public init(type: String, input: [OpenAI.InputMessageParam]) {
            self.type = type
            self.input = input
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputCancel: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputToolResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var turnId: String
        public var callId: String
        public var success: Bool
        public var output: OpenAI.FunctionCallOutputParam?
        public var error: String?

        public init(type: String, turnId: String, callId: String, success: Bool, output: OpenAI.FunctionCallOutputParam? = nil, error: String? = nil) {
            self.type = type
            self.turnId = turnId
            self.callId = callId
            self.success = success
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationErrorResource: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTurnTraceResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var sessionId: String
        public var createdAt: Int64
        public var otlp: JSON

        public init(id: String, object: String, sessionId: String, createdAt: Int64, otlp: JSON) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.createdAt = createdAt
            self.otlp = otlp
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentParamNone: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
