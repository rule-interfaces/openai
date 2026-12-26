public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum SessionRequiredActionResource: Hashable, Sendable, JSON.Coded {
        indirect case sessionRequiredActionResourceMcpApprovalRequest(OpenAI.SessionRequiredActionResourceMcpApprovalRequest)
        indirect case sessionRequiredActionResourceComputerUseApprovalRequest(OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest)
        indirect case sessionRequiredActionResourceFunctionCall(OpenAI.SessionRequiredActionResourceFunctionCall)
        indirect case sessionRequiredActionResourceEnvironmentConnection(OpenAI.SessionRequiredActionResourceEnvironmentConnection)
        case other(JSON)
    }
}

extension OpenAI.SessionRequiredActionResource {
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
