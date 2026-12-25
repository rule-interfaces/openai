public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionBudgetControlResource: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var consumed: Int64?

        public init(limit: Int64? = nil, consumed: Int64? = nil) {
            self.limit = limit
            self.consumed = consumed
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionExpirationResource: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var minutes: Int64

        public init(anchor: String, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAI {
    public enum SessionRequiredActionResource: Hashable, Sendable, JSON.Coded {
        indirect case sessionRequiredActionResourceMcpApprovalRequest(OpenAI.SessionRequiredActionResourceMcpApprovalRequest)
        indirect case sessionRequiredActionResourceComputerUseApprovalRequest(OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest)
        indirect case sessionRequiredActionResourceFunctionCall(OpenAI.SessionRequiredActionResourceFunctionCall)
        indirect case sessionRequiredActionResourceEnvironmentConnection(OpenAI.SessionRequiredActionResourceEnvironmentConnection)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function_call") {
                        return .sessionRequiredActionResourceFunctionCall(try OpenAI.SessionRequiredActionResourceFunctionCall.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("mcp_approval_request") {
                        return .sessionRequiredActionResourceMcpApprovalRequest(try OpenAI.SessionRequiredActionResourceMcpApprovalRequest.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("computer_use_approval_request") {
                        return .sessionRequiredActionResourceComputerUseApprovalRequest(try OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("environment_connection") {
                        return .sessionRequiredActionResourceEnvironmentConnection(try OpenAI.SessionRequiredActionResourceEnvironmentConnection.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .sessionRequiredActionResourceMcpApprovalRequest(let value): try OpenAI.SessionRequiredActionResourceMcpApprovalRequest.coder.json(value)
                    case .sessionRequiredActionResourceComputerUseApprovalRequest(let value): try OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest.coder.json(value)
                    case .sessionRequiredActionResourceFunctionCall(let value): try OpenAI.SessionRequiredActionResourceFunctionCall.coder.json(value)
                    case .sessionRequiredActionResourceEnvironmentConnection(let value): try OpenAI.SessionRequiredActionResourceEnvironmentConnection.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
