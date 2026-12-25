public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceComputerUseApprovalRequest: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.ComputerUseApprovalRequestKindResource

        public init(type: String, turnId: String, requestId: String, request: OpenAI.ComputerUseApprovalRequestKindResource) {
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceFunctionCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var turnId: String
        public var callId: String
        public var name: String
        public var arguments: JSON

        public init(type: String, turnId: String, callId: String, name: String, arguments: JSON) {
            self.type = type
            self.turnId = turnId
            self.callId = callId
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceEnvironmentConnection: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environmentId: String

        public init(type: String, environmentId: String) {
            self.type = type
            self.environmentId = environmentId
        }
    }
}
